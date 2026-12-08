"""国土数値情報 C28 空港データのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から全国版の空港データ
（空港区域・標点・ターミナルビル・調査内容の Shapefile）をダウンロードし展開する。
zip には Shift-JIS 版と UTF-8 版が同梱されるため、文字化けを避けて UTF-8 版のみを取り出す。

データソース: 空港データ（令和3年）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-C28-2021.html
"""

import logging
import zipfile
from pathlib import Path

from pipelines.download import download
from pipelines.source_file import forget, record, recorded

logger = logging.getLogger("pipelines")

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-C28-2021.html"
URL = "https://nlftp.mlit.go.jp/ksj/gml/data/C28/C28-21/C28-21_GML.zip"

# 空港区域（面）・標点（点）・ターミナルビル（点）・調査内容（属性のみ）
_LAYERS = (
    "C28-21_Airport",
    "C28-21_AirportReferencePoint",
    "C28-21_TerminalBuilding",
    "C28-21_SurveyContent",
)
_EXTS = (".shp", ".shx", ".dbf", ".prj")

EXPECTED_SHP = "C28-21_Airport.shp"


def download_airport(dest_dir: str) -> None:
    """全国版の空港データをダウンロードし展開する。

    zip 内の UTF-8 版 Shapefile のみをフラットに配置する。
    既にダウンロード済みの場合はスキップする。
    """
    dest = Path(dest_dir)
    dest.mkdir(parents=True, exist_ok=True)

    paths = [dest / f"{layer}.shp" for layer in _LAYERS]
    if (dest / EXPECTED_SHP).exists() and recorded(dest, paths):
        logger.info(f"  skip (already exists: {dest / EXPECTED_SHP})")
        return

    forget(dest, paths)
    zip_path = dest / "C28-21_GML.zip"

    logger.info("  downloading C28 airport data...")
    source = download(URL, zip_path)

    with zipfile.ZipFile(zip_path) as zf:
        for layer in _LAYERS:
            for ext in _EXTS:
                member = f"UTF-8/{layer}{ext}"
                with zf.open(member) as src, open(dest / f"{layer}{ext}", "wb") as dst:
                    dst.write(src.read())

    zip_path.unlink()
    record(dest, [{**source, "page_url": PAGE_URL, "paths": [str(p) for p in paths]}])
    logger.info(f"  airport data ready in {dest}")
