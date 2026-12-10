"""国土数値情報 A43 伝統的建造物群保存地区データのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から伝統的建造物群保存地区データの
全国版をダウンロードし、Parquet に変換して配置する。市町村が文化財保護法に基づいて
決定した保存地区の範囲を、文化庁の資料から整備したもの。

配布の範囲
----------
使用許諾は CC BY 4.0。整備は 2018 年度版（データ基準日は 2019 年 1 月 1 日）だけで、
全国で 1 つの zip に収まる。

配布ファイルの形式
------------------
zip にはシェープファイルと GeoJSON が入る。どちらも文字コードは CP932 で、DuckDB の
ST_Read は読めない。GeoJSON は文字列に含まれる CP932 の 2 バイト文字の 2 バイト目が
0x5C（バックスラッシュ）のとき、その後ろにもう 1 つ 0x5C を足して書き出されている
（「表町」が「表\\町」になる）。このままでは JSON として読めないので、2 バイト文字の
区切りを追いながら足された 0x5C を取り除き、UTF-8 に変換して ST_Read に渡す。

データソース: 伝統的建造物群保存地区（A43、2018年度）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A43.html
"""

import json
import logging
import re
import zipfile
from pathlib import Path
from urllib.parse import urljoin

import duckdb

from pipelines.download import download, fetch_text

logger = logging.getLogger("pipelines")

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A43.html"

# 取り込む版（ファイル名の A43-<yy>）
FILE_PREFIX = "A43-18"

# データ項目全体に付く使用許諾条件。記載が変わったら取り込みを続けない
LICENSE_TEXT = "CC_BY_4.0"

# 全国の保存地区数の下限。取得した件数がこれを下回るときは配布が欠けているとみなす
MIN_FEATURES = 100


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


def _national_url(html: str) -> str:
    """ダウンロード一覧から全国版の zip の URL を取り出す。"""
    for path in re.findall(r"DownLd\([^)]*'([^']+\.zip)'", html):
        url = urljoin(PAGE_URL, path)
        if url.rsplit("/", 1)[-1] == f"{FILE_PREFIX}_GML.zip":
            return url
    raise SystemExit(f"download list changed: {FILE_PREFIX}_GML.zip not found")


def _fix_cp932_escape(raw: bytes) -> bytes:
    """2 バイト目が 0x5C の文字の後ろに足された 0x5C を取り除く。"""
    out = bytearray()
    i = 0
    n = len(raw)
    while i < n:
        b = raw[i]
        if (0x81 <= b <= 0x9F or 0xE0 <= b <= 0xFC) and i + 1 < n:
            out += raw[i : i + 2]
            if raw[i + 1] == 0x5C and i + 2 < n and raw[i + 2] == 0x5C:
                i += 3
            else:
                i += 2
        else:
            out.append(b)
            i += 1
    return bytes(out)


def _extract(zip_path: Path, tmp_dir: Path) -> Path:
    """zip から GeoJSON を取り出し、UTF-8 に直して書き出す。"""
    with zipfile.ZipFile(zip_path) as zf:
        member = next(
            (i for i in zf.infolist() if i.orig_filename.endswith(".geojson")),
            None,
        )
        if member is None:
            raise SystemExit(f"geojson not found in {zip_path.name}")
        raw = zf.read(member)
    text = _fix_cp932_escape(raw).decode("cp932")
    features = json.loads(text)["features"]
    if len(features) < MIN_FEATURES:
        raise SystemExit(f"{zip_path.name} changed: only {len(features)} features")
    path = tmp_dir / f"{FILE_PREFIX}.geojson"
    path.write_text(text, encoding="utf-8")
    return path


def _convert(geojson: Path, parquet_path: Path) -> None:
    """GeoJSON を Parquet に変換する。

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
                    CAST(A43_003 AS VARCHAR) AS municipality_code,
                    CAST(A43_002 AS VARCHAR) AS municipality_name,
                    CAST(A43_004 AS VARCHAR) AS district_name,
                    CAST(A43_005 AS VARCHAR) AS designation_code,
                    CAST(A43_006 AS VARCHAR) AS address,
                    CAST(A43_007 AS VARCHAR) AS district_type,
                    CAST(A43_008 AS VARCHAR) AS selected_date,
                    CAST(A43_009 AS DOUBLE) AS area_ha,
                    CAST(A43_010 AS VARCHAR) AS heritage_url,
                    ST_AsWKB(geom) AS geom
                FROM ST_Read('{geojson.as_posix()}')
            ) TO '{tmp_path.as_posix()}' (FORMAT PARQUET, COMPRESSION ZSTD)
            """
        )
    finally:
        con.close()
    tmp_path.rename(parquet_path)


def download_historic_district(dest_dir: str) -> None:
    """伝統的建造物群保存地区データを Parquet 化する。

    変換済みの Parquet があればスキップする（冪等）。
    """
    dest = Path(dest_dir)
    tmp_dir = dest / "tmp"
    parquet_dir = dest / "parquet"
    for d in (tmp_dir, parquet_dir):
        d.mkdir(parents=True, exist_ok=True)

    parquet_path = parquet_dir / f"{FILE_PREFIX}.parquet"
    if parquet_path.exists():
        logger.info(f"  skip {FILE_PREFIX} (already converted)")
        return

    html = _fetch_page()
    _check_license(html)
    url = _national_url(html)
    zip_path = tmp_dir / f"{FILE_PREFIX}_GML.zip"
    logger.info(f"  downloading {FILE_PREFIX}...")
    download(url, zip_path)

    try:
        geojson = _extract(zip_path, tmp_dir)
        try:
            _convert(geojson, parquet_path)
        finally:
            geojson.unlink(missing_ok=True)
    finally:
        zip_path.unlink(missing_ok=True)

    logger.info(f"  historic district data ready in {parquet_dir}")
