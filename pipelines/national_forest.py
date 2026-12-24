"""国土数値情報 A45 国有林野データのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から国有林野データを都道府県単位で
ダウンロードし、Parquet に変換して配置する。林野庁の国有林 GIS の小班区画
（国有林を管理する最小の区画）のポリゴンと、樹種・林齢・材積・保安林などの属性を持つ。

配布の範囲
----------
使用許諾は CC BY 4.0。整備は 2019 年度版（2018 年 4 月 1 日時点）だけで、
47 都道府県すべてに配布がある。

配布ファイルの形式
------------------
zip にはシェープファイル・GeoJSON・GML が入る。シェープファイルの .dbf は CP932 なので、
UTF-8 の GeoJSON を使う。GeoJSON は北海道で 1GB を超えるため、都道府県ごとに
Parquet へ変換してすぐ削除する。

データソース: 国有林野（A45、2019年度）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A45.html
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

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A45.html"

# 取り込む版（ファイル名の A45-<yy>）
FILE_PREFIX = "A45-19"

PREFECTURE_CODES = {f"{i:02d}" for i in range(1, 48)}

# データ項目全体に付く使用許諾条件。記載が変わったら取り込みを続けない
LICENSE_TEXT = "オープンデータ（CC_BY_4.0）"


def _prefectures() -> set[str] | None:
    """処理対象を絞る都道府県コード。

    NLFTP_NATIONAL_FOREST_PREFECTURES（カンマ区切り、例: "13,47"）で絞り込める。
    未指定なら 47 都道府県すべて。
    """
    env = os.environ.get("NLFTP_NATIONAL_FOREST_PREFECTURES")
    if not env:
        return None
    return {p.strip() for p in env.split(",") if p.strip()}


def _fetch_page() -> str:
    """配布ページの HTML を取得する（HTML コメントは落とす）。"""
    html = fetch_text(PAGE_URL)
    return re.sub(r"<!--.*?-->", "", html, flags=re.DOTALL)


def _check_license(html: str) -> None:
    """使用許諾条件が CC BY 4.0 のままであることを確かめる。"""
    match = re.search(r"このデータの使用許諾条件(.{0,200})", html, flags=re.DOTALL)
    if match is None:
        raise SystemExit("license section not found on the distribution page")
    if LICENSE_TEXT not in re.sub(r"<[^>]+>", "", match.group(1)):
        raise SystemExit("license terms changed: CC BY 4.0 statement not found")


def _parse_files(html: str) -> list[tuple[str, str, str]]:
    """ダウンロード一覧から (ファイル名, 都道府県コード, URL) を取り出す。"""
    files = {}
    for path in re.findall(r"DownLd\([^)]*'([^']+\.zip)'", html):
        url = urljoin(PAGE_URL, path)
        stem = url.rsplit("/", 1)[-1].removesuffix("_GML.zip")
        match = re.fullmatch(rf"{FILE_PREFIX}_(\d{{2}})", stem)
        if match and match.group(1) in PREFECTURE_CODES:
            files[stem] = (stem, match.group(1), url)
    missing = sorted(PREFECTURE_CODES - {pref for _, pref, _ in files.values()})
    if missing:
        raise SystemExit(f"download list changed: prefectures missing {missing}")
    return sorted(files.values())


def _extract(zip_path: Path, stem: str, tmp_dir: Path) -> Path:
    """zip から GeoJSON を取り出す。"""
    with zipfile.ZipFile(zip_path) as zf:
        member = next(
            (
                i
                for i in zf.infolist()
                # zip 内のパス区切りが円記号のことがあるので末尾で照合する
                if i.orig_filename.replace("\\", "/").endswith(f"{stem}.geojson")
            ),
            None,
        )
        if member is None:
            raise SystemExit(f"{stem}.geojson not found in {zip_path.name}")
        path = tmp_dir / f"{stem}.geojson"
        with zf.open(member) as src, open(path, "wb") as dst:
            shutil.copyfileobj(src, dst, 1024 * 1024)
    return path


def _convert(geojson: Path, parquet_path: Path, pref: str) -> None:
    """GeoJSON を Parquet に変換する。

    属性名と値は原典のまま残し、列名の付け替えとコードの変換は dbt 側で行う。
    ジオメトリは WKB (BLOB) で保存し、dbt 側で ST_GeomFromWKB で復元する。
    一時ファイルに書き出してからリネームすることで、中断時に不完全な
    Parquet が変換済みとして残らないようにする。
    """
    tmp_path = parquet_path.with_suffix(".parquet.tmp")
    con = duckdb.connect()
    try:
        con.execute("INSTALL spatial; LOAD spatial;")
        con.execute(
            f"""
            COPY (
                SELECT
                    '{pref}' AS prefecture_code,
                    COLUMNS('^A45_[0-9]{{3}}$')::VARCHAR,
                    ST_AsWKB(geom) AS geom
                FROM ST_Read('{geojson.as_posix()}')
            ) TO '{tmp_path.as_posix()}' (FORMAT PARQUET, COMPRESSION ZSTD)
            """
        )
    finally:
        con.close()
    tmp_path.rename(parquet_path)


def download_national_forest(dest_dir: str) -> None:
    """国有林野データを Parquet 化する。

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

        try:
            geojson = _extract(zip_path, stem, tmp_dir)
            try:
                _convert(geojson, parquet_path, pref)
            finally:
                geojson.unlink(missing_ok=True)
        finally:
            zip_path.unlink(missing_ok=True)

        record(
            dest, [{**source, "page_url": PAGE_URL, "paths": [str(parquet_path)]}]
        )

    logger.info(f"  national forest data ready in {parquet_dir}")
