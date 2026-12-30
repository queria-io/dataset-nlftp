"""国土数値情報 A12 農業地域データのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から農業地域データを都道府県単位で
ダウンロードし、Parquet に変換して配置する。土地利用基本計画に基づく農業地域と、
その細区分の農用地区域を、2 層のポリゴンで収録する。

配布の範囲と利用条件による絞り込み
----------------------------------
使用許諾は「オープンデータ（CC_BY_4.0（一部制限））」で、制限は「岡山県のみ
非商用」。商用利用を許諾していない岡山県は取り込まない。配布ページの記載が
変わった場合（制限のある都道府県が増減した場合）は、判定できないのでエラーで
止める。整備年度は 2015 年度版が最新で、47 都道府県すべてに配布がある。

配布ファイルの形式
------------------
zip には GeoJSON が無く、シェープファイルと GML だけが入る。シェープファイルは
層ごとに 1 つ（LAYER_NO が 5=農業地域・6=農用地区域）で、北海道は地区ごとの
フォルダに分かれる。.dbf の文字コードは CP932 で、DuckDB の ST_Read は日本語の値を
読めないので、日本語が入る市町村名（CTV_NAME）は読まない。

出典: 農業地域（A12、2015年度）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A12.html
"""

import logging
import os
import re
import shutil
import zipfile
from pathlib import Path
from urllib.parse import urljoin

import duckdb

from pipelines.download import download, fetch_text
from pipelines.source_file import forget, record, recorded

logger = logging.getLogger("pipelines")

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A12.html"

# 取り込む整備年度（ファイル名の A12-<yy>）
FILE_PREFIX = "A12-15"

PREFECTURE_CODES = {f"{i:02d}" for i in range(1, 48)}

# 使用許諾に付く制限（配布ページの記載）と、それに該当する都道府県。
# 記載が変わったらどの都道府県が取り込めるか判定できないので止める
LICENSE_TEXT = "オープンデータ（CC_BY_4.0（一部制限））"
RESTRICTION_TEXT = "岡山県のみ非商用"
EXCLUDED_PREFECTURES = {"33"}

# 層番号（LAYER_NO）。農業地域と農用地区域の 2 層
LAYER_NUMBERS = {5, 6}


def _prefectures() -> set[str] | None:
    """処理対象を絞る都道府県コード。

    NLFTP_AGRICULTURAL_AREA_PREFECTURES（カンマ区切り、例: "13,47"）で絞り込める。
    未指定なら取り込める都道府県すべて。
    """
    env = os.environ.get("NLFTP_AGRICULTURAL_AREA_PREFECTURES")
    if not env:
        return None
    return {p.strip() for p in env.split(",") if p.strip()}


def _fetch_page() -> str:
    """配布ページの HTML を取得する（HTML コメントは落とす）。"""
    html = fetch_text(PAGE_URL)
    return re.sub(r"<!--.*?-->", "", html, flags=re.DOTALL)


def _check_license(html: str) -> None:
    """使用許諾条件と制限が、岡山県を除く前提のままであることを確かめる。"""
    text = re.sub(r"<[^>]+>", "", html)
    if LICENSE_TEXT not in text or RESTRICTION_TEXT not in text:
        raise SystemExit(
            "license terms changed: check which prefectures can be imported"
        )


def _parse_files(html: str) -> list[tuple[str, str, str]]:
    """ダウンロード一覧から (ファイル名, 都道府県コード, URL) を取り出す。"""
    files = []
    seen = set()
    for path in re.findall(r"DownLd\([^)]*'([^']+\.zip)'", html):
        url = urljoin(PAGE_URL, path)
        stem = url.rsplit("/", 1)[-1].removesuffix("_GML.zip")
        match = re.fullmatch(rf"{FILE_PREFIX}_(\d{{2}})", stem)
        if not match or match.group(1) not in PREFECTURE_CODES or stem in seen:
            continue
        seen.add(stem)
        files.append((stem, match.group(1), url))
    missing = sorted(PREFECTURE_CODES - {pref for _, pref, _ in files})
    if missing:
        raise SystemExit(f"download list changed: prefectures missing {missing}")
    return sorted(f for f in files if f[1] not in EXCLUDED_PREFECTURES)


def _extract(zip_path: Path, tmp_dir: Path) -> list[Path]:
    """zip からシェープファイルの構成ファイルを取り出し、.shp のパスの一覧を返す。"""
    shps = []
    with zipfile.ZipFile(zip_path) as zf:
        for info in zf.infolist():
            name = info.orig_filename.replace("\\", "/").rsplit("/", 1)[-1]
            if info.is_dir() or not name.lower().endswith((".shp", ".shx", ".dbf", ".prj")):
                continue
            with zf.open(info) as src, open(tmp_dir / name, "wb") as dst:
                shutil.copyfileobj(src, dst, 1024 * 1024)
            if name.lower().endswith(".shp"):
                shps.append(tmp_dir / name)
    if not shps:
        raise SystemExit(f"no shapefile found in {zip_path.name}")
    return sorted(shps)


def _convert(shps: list[Path], parquet_path: Path, pref: str) -> None:
    """シェープファイル（層ごと）を 1 つの Parquet に変換する。

    ジオメトリは WKB (BLOB) で保存し、dbt 側で ST_GeomFromWKB で復元する。
    一時ファイルに書き出してからリネームすることで、中断時に不完全な
    Parquet が変換済みとして残らないようにする。2 層が揃っていないとき、
    県コードが配布ファイルの県と違うときは止める。
    """
    tmp_path = parquet_path.with_suffix(".parquet.tmp")
    con = duckdb.connect()
    try:
        con.execute("INSTALL spatial; LOAD spatial;")
        selects = [
            f"""
            SELECT
                CAST(PREFEC_CD AS INTEGER) AS file_prefecture_number,
                CAST(LAYER_NO AS INTEGER) AS layer_number,
                CAST(FIS_YEAR AS VARCHAR) AS fiscal_year,
                ST_AsWKB(geom) AS geom
            FROM ST_Read('{shp.as_posix()}')
            """
            for shp in shps
        ]
        con.execute(f"CREATE TEMP TABLE area AS {' UNION ALL '.join(selects)}")
        layers = {r[0] for r in con.execute("SELECT DISTINCT layer_number FROM area").fetchall()}
        if layers != LAYER_NUMBERS:
            raise SystemExit(f"unexpected layer numbers in {pref}: {sorted(layers)}")
        other = con.execute(
            "SELECT count(*) FROM area WHERE file_prefecture_number <> ?", [int(pref)]
        ).fetchone()[0]
        if other:
            raise SystemExit(f"{other} rows of {pref} belong to another prefecture")
        con.execute(
            f"""
            COPY (
                SELECT
                    '{pref}' AS prefecture_code,
                    layer_number,
                    fiscal_year,
                    geom
                FROM area
            ) TO '{tmp_path.as_posix()}' (FORMAT PARQUET, COMPRESSION ZSTD)
            """
        )
    finally:
        con.close()
    tmp_path.rename(parquet_path)


def download_agricultural_area(dest_dir: str) -> None:
    """農業地域データ（岡山県を除く）を Parquet 化する。

    都道府県ごとに zip をダウンロードして Parquet に変換し、zip は変換後すぐ
    削除する。変換済みで取得の記録があるファイルはスキップするため、途中で中断しても
    再実行で続きから処理できる（冪等）。
    """
    dest = Path(dest_dir)
    tmp_dir = dest / "tmp"
    parquet_dir = dest / "parquet"
    for d in (tmp_dir, parquet_dir):
        d.mkdir(parents=True, exist_ok=True)

    html = _fetch_page()
    _check_license(html)
    files = _parse_files(html)
    logger.info(f"  {len(files)} prefecture files listed")

    only = _prefectures()
    for stem, pref, url in files:
        if only is not None and pref not in only:
            continue

        parquet_path = parquet_dir / f"{stem}.parquet"
        if parquet_path.exists() and recorded(dest, [parquet_path]):
            logger.info(f"  skip {stem} (already converted)")
            continue

        forget(dest, [parquet_path])
        zip_path = tmp_dir / f"{stem}_GML.zip"
        logger.info(f"  downloading {stem}...")
        source = download(url, zip_path)

        shps: list[Path] = []
        try:
            shps = _extract(zip_path, tmp_dir)
            _convert(shps, parquet_path, pref)
        finally:
            for shp in shps:
                for suffix in (".shp", ".shx", ".dbf", ".prj"):
                    shp.with_suffix(suffix).unlink(missing_ok=True)
            zip_path.unlink(missing_ok=True)

        record(
            dest, [{**source, "page_url": PAGE_URL, "paths": [str(parquet_path)]}]
        )

    logger.info(f"  agricultural area data ready in {parquet_dir}")
