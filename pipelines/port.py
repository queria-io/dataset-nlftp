"""国土数値情報 S10a 港湾間流通量・海上経路データのダウンロード。

国土交通省「国土数値情報ダウンロードサイト」から全国版の港湾間流通量（出発港と到着港を
結ぶ線）と海上経路（定期便の航路）をダウンロードし、GeoJSON を取り出す。
zip には Shapefile・GeoJSON・GML が同梱される。GeoJSON は UTF-8 で DuckDB の ST_Read が
そのまま読めるので、GeoJSON を取り出す。

配布の範囲
----------
最新は 2016 年度版（港湾間流通量は 2015 年、海上経路は 2016 年の時点）で、使用許諾は商用可。
同じ「流通量」でも空港間流通量（S10b）は非商用なので取り込まない。

データソース: 港湾間流通量・海上経路データ（S10a、2016年度）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-S10a-2016.html
"""

import logging
import re
import zipfile
from pathlib import Path

from pipelines.download import download, fetch_text
from pipelines.source_file import forget, record, recorded

logger = logging.getLogger("pipelines")

PAGE_URL = "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-S10a-2016.html"
URL = "https://nlftp.mlit.go.jp/ksj/gml/data/S10a/S10a-16/S10a-16_GML.zip"

_LAYERS = ("S10a-16_BetweenPort", "S10a-16_SeaRoute")

EXPECTED_GEOJSON = "S10a-16_BetweenPort.geojson"


def _check_license() -> None:
    """使用許諾条件が商用可のままであることを確かめる。"""
    html = re.sub(r"<!--.*?-->", "", fetch_text(PAGE_URL), flags=re.DOTALL)
    match = re.search(r"このデータの使用許諾条件(.{0,200})", html, flags=re.DOTALL)
    if match is None:
        raise SystemExit("license section not found on the distribution page")
    text = re.sub(r"<[^>]+>", "", match.group(1))
    if "商用可" not in text or "非商用" in text:
        raise SystemExit("license terms changed: commercial use statement not found")


def download_port(dest_dir: str) -> None:
    """全国版の港湾間流通量・海上経路データをダウンロードして GeoJSON を展開する。

    既に展開済みで取得の記録もあるときはスキップする。
    """
    dest = Path(dest_dir)
    dest.mkdir(parents=True, exist_ok=True)

    paths = [dest / f"{layer}.geojson" for layer in _LAYERS]
    if (dest / EXPECTED_GEOJSON).exists() and recorded(dest, paths):
        logger.info(f"  skip (already exists: {dest / EXPECTED_GEOJSON})")
        return

    _check_license()
    forget(dest, paths)
    zip_path = dest / "S10a-16_GML.zip"

    logger.info("  downloading S10a port data...")
    source = download(URL, zip_path)

    try:
        with zipfile.ZipFile(zip_path) as zf:
            for layer in _LAYERS:
                with zf.open(f"{layer}.geojson") as src, open(dest / f"{layer}.geojson", "wb") as dst:
                    dst.write(src.read())
    finally:
        zip_path.unlink(missing_ok=True)

    record(dest, [{**source, "page_url": PAGE_URL, "paths": [str(p) for p in paths]}])
    logger.info(f"  port data ready in {dest}")
