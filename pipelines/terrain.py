"""国土数値情報 G04-a 標高・傾斜度3次メッシュデータのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から標高・傾斜度3次メッシュ
データを 1 次メッシュ単位でダウンロードし、Parquet に変換して配置する。
3 次メッシュ（約 1km 四方）ごとに、標高（平均・最高・最低）と傾斜角度
（最大・最小・平均）・傾斜方向を持つ。

配布の範囲
----------
使用許諾は「商用可」。整備年度は 2011 年度だけで、1 次メッシュ 176 個ぶんの
zip がある。標高は東日本大震災より前の基盤地図情報数値標高モデル（10m メッシュ）
から算出されている。

配布ファイルの形式
------------------
zip には GeoJSON が無く、シェープファイルと GML だけが入る。シェープファイルには
.prj が無い（座標系は JGD2000 の緯度経度）。属性は数値と 1 桁のコードだけで日本語の
文字列を持たないので、.dbf の文字コードに関係なく DuckDB の ST_Read で読める。
整備データが無いメッシュ（海上など）は属性に "unknown" が入る。

データソース: 標高・傾斜度3次メッシュ（G04-a、2011年度）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G04-a.html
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

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G04-a.html"

# 取り込む整備年度（ファイル名の G04-a-<yy>）
FILE_PREFIX = "G04-a-11"

# 配布ページに並ぶ 1 次メッシュの数。これを下回るときは一覧の形が変わったとみなして止める
MIN_FILES = 176

# シェープファイルとして読むのに要る構成ファイル
SHAPEFILE_SUFFIXES = (".shp", ".shx", ".dbf")


def _meshes() -> set[str] | None:
    """処理対象を絞る 1 次メッシュコード。

    NLFTP_TERRAIN_MESHES（カンマ区切り、例: "5339,5340"）で絞り込める。
    未指定なら配布のあるメッシュすべて。
    """
    env = os.environ.get("NLFTP_TERRAIN_MESHES")
    if not env:
        return None
    return {m.strip() for m in env.split(",") if m.strip()}


def _fetch_page() -> str:
    """配布ページの HTML を取得する（HTML コメントは落とす）。"""
    html = fetch_text(PAGE_URL)
    return re.sub(r"<!--.*?-->", "", html, flags=re.DOTALL)


def _parse_files(html: str) -> list[tuple[str, str, str]]:
    """ダウンロード一覧から (ファイル名, 1 次メッシュコード, URL) を取り出す。"""
    files = []
    seen = set()
    for path in re.findall(r"DownLd\([^)]*'([^']+\.zip)'", html):
        url = urljoin(PAGE_URL, path)
        stem = url.rsplit("/", 1)[-1].removesuffix("_GML.zip")
        match = re.fullmatch(rf"{re.escape(FILE_PREFIX)}_(\d{{4}})-jgd", stem)
        if not match or stem in seen:
            continue
        seen.add(stem)
        files.append((stem, match.group(1), url))
    if len(files) < MIN_FILES:
        raise SystemExit(
            f"download list changed: {len(files)} files listed, expected {MIN_FILES}"
        )
    return sorted(files)


def _extract(zip_path: Path, stem: str, tmp_dir: Path) -> Path:
    """zip からシェープファイルの構成ファイルを取り出し、.shp のパスを返す。"""
    with zipfile.ZipFile(zip_path) as zf:
        for suffix in SHAPEFILE_SUFFIXES:
            name = f"{stem}_ElevationAndSlopeAngleTertiaryMesh{suffix}"
            member = next(
                (
                    i
                    for i in zf.infolist()
                    # zip 内のパス区切りが円記号のことがあるので末尾で照合する
                    if i.orig_filename.replace("\\", "/").endswith(name)
                ),
                None,
            )
            if member is None:
                raise SystemExit(f"{name} not found in {zip_path.name}")
            with zf.open(member) as src, open(tmp_dir / name, "wb") as dst:
                shutil.copyfileobj(src, dst, 1024 * 1024)
    return tmp_dir / f"{stem}_ElevationAndSlopeAngleTertiaryMesh.shp"


def _convert(shp: Path, parquet_path: Path) -> None:
    """シェープファイルを Parquet に変換する。

    属性は文字列のまま保存し、数値への変換は dbt 側で行う。ジオメトリは
    WKB (BLOB) で保存し、dbt 側で ST_GeomFromWKB で復元する。一時ファイルに
    書き出してからリネームすることで、中断時に不完全な Parquet が変換済みとして
    残らないようにする。
    """
    tmp_path = parquet_path.with_suffix(".parquet.tmp")
    con = duckdb.connect()
    try:
        con.execute("INSTALL spatial; LOAD spatial;")
        con.execute(
            f"""
            COPY (
                SELECT
                    CAST(G04a_001 AS VARCHAR) AS mesh_id,
                    CAST(G04a_002 AS VARCHAR) AS mean_elevation_m,
                    CAST(G04a_003 AS VARCHAR) AS max_elevation_m,
                    CAST(G04a_004 AS VARCHAR) AS min_elevation_m,
                    CAST(G04a_006 AS VARCHAR) AS max_slope_deg,
                    CAST(G04a_007 AS VARCHAR) AS max_slope_direction_code,
                    CAST(G04a_008 AS VARCHAR) AS min_slope_deg,
                    CAST(G04a_009 AS VARCHAR) AS min_slope_direction_code,
                    CAST(G04a_010 AS VARCHAR) AS mean_slope_deg,
                    ST_AsWKB(geom) AS geom
                FROM ST_Read('{shp.as_posix()}')
            ) TO '{tmp_path.as_posix()}' (FORMAT PARQUET, COMPRESSION ZSTD)
            """
        )
    finally:
        con.close()
    tmp_path.rename(parquet_path)


def download_terrain(dest_dir: str) -> None:
    """標高・傾斜度3次メッシュデータを Parquet 化する。

    1 次メッシュごとに zip をダウンロードして Parquet に変換し、zip は変換後すぐ
    削除する。変換済みで取得の記録があるファイルはスキップするため、途中で中断しても
    再実行で続きから処理できる（冪等）。
    """
    dest = Path(dest_dir)
    tmp_dir = dest / "tmp"
    parquet_dir = dest / "parquet"
    for d in (tmp_dir, parquet_dir):
        d.mkdir(parents=True, exist_ok=True)

    files = _parse_files(_fetch_page())
    logger.info(f"  {len(files)} mesh files listed")

    only = _meshes()
    for stem, mesh, url in files:
        if only is not None and mesh not in only:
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
            shp_path = _extract(zip_path, stem, tmp_dir)
            try:
                _convert(shp_path, parquet_path)
            finally:
                for suffix in SHAPEFILE_SUFFIXES:
                    shp_path.with_suffix(suffix).unlink(missing_ok=True)
        finally:
            zip_path.unlink(missing_ok=True)

        record(
            dest, [{**source, "page_url": PAGE_URL, "paths": [str(parquet_path)]}]
        )

    logger.info(f"  terrain data ready in {parquet_dir}")
