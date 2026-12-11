"""国土数値情報 P29 学校データのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から全国版の学校データ
（小学校・中学校・高等学校・大学・幼稚園等のポイント）をダウンロードし
展開する。zip には Shift-JIS の Shapefile と UTF-8 の GeoJSON が同梱される
ため、文字化けを避けて UTF-8 版の GeoJSON のみを取り出す。

データソース: 学校データ（2023年度・令和5年度）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P29-2023.html
"""

import logging
import zipfile
from pathlib import Path

from pipelines.download import download
from pipelines.source_file import forget, record, recorded

logger = logging.getLogger("pipelines")

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P29-2023.html"
URL = "https://nlftp.mlit.go.jp/ksj/gml/data/P29/P29-23/P29-23_GML.zip"

# zip 内の UTF-8 GeoJSON（Shapefile の .dbf は Shift-JIS で文字化けするため使わない）
EXPECTED_GEOJSON = "P29-23.geojson"
MEMBER = f"P29-23_GML/{EXPECTED_GEOJSON}"


def download_school(dest_dir: str) -> None:
    """全国版の学校データ（ポイント）をダウンロードし展開する。

    zip 内の UTF-8 版 GeoJSON のみをフラットに配置する。
    既にダウンロード済みの場合はスキップする。
    """
    dest = Path(dest_dir)
    dest.mkdir(parents=True, exist_ok=True)

    if (dest / EXPECTED_GEOJSON).exists() and recorded(dest, [dest / EXPECTED_GEOJSON]):
        logger.info(f"  skip (already exists: {dest / EXPECTED_GEOJSON})")
        return

    forget(dest, [dest / EXPECTED_GEOJSON])
    zip_path = dest / "P29-23_GML.zip"

    logger.info("  downloading P29 school data...")
    source = download(URL, zip_path)

    with zipfile.ZipFile(zip_path) as zf:
        with zf.open(MEMBER) as src, open(dest / EXPECTED_GEOJSON, "wb") as dst:
            dst.write(src.read())

    zip_path.unlink()
    record(dest, [{**source, "page_url": PAGE_URL, "paths": [str(dest / EXPECTED_GEOJSON)]}])
    logger.info(f"  school data ready in {dest}")
