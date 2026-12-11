"""公開・商用利用が確認できた国土数値情報 P14 福祉施設を取得する。"""

import json
import logging
import shutil
import zipfile
from pathlib import Path
from tempfile import TemporaryDirectory

from pipelines.download import download
from pipelines.source_file import forget, record, recorded

logger = logging.getLogger("pipelines")

PAGE_URLS = {
    2023: "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P14-2023.html",
    2021: "https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P14-v2_1.html",
}
URL_TEMPLATE = "https://nlftp.mlit.go.jp/ksj/gml/data/P14/P14-{edition}/P14-{edition}_{pref:02d}_GML.zip"
TERMS_URL_TEMPLATE = "https://nlftp.mlit.go.jp/ksj/gml/codelist/R{reign_year}_Terms_of_Use_WelfareInstitution.xlsx"
TERMS_SHA256 = {
    2023: "f1436a9949ca88b9399f49b6a88621eefb3f4e17d17cb5e95719bdeb4e16b04f",
    2021: "0bd1f552e76433b1eab9fe66d25be56b352f3f6d78b7786b26aeeab4905468d1",
}
MERGED_GEOJSON = "welfare.geojson"

# 2023年度の利用条件表で個別の公開条件または商用利用条件が指定された自治体を除く。
# 施設単位の条件がある自治体は、自治体の範囲で除外する。
EXCLUDED_PREFECTURES_2023 = {1, 3, 4, 6, 9, 10, 14, 21, 22, 25, 27, 28, 30, 32, 33, 38, 39, 40, 41, 42, 47}
EXCLUDED_CITIES_2023 = {"11203", "23202", "23211"}  # 川口市、岡崎市、豊田市

# 2023年度を使えない地域では、2021年度の利用条件表で「公開可・商用利用可」と
# 付帯条件なしで明記された範囲を使う。政令市のコードの接頭辞は行政区も含む。
INCLUDED_CITY_PREFIXES_2021 = {
    22: "2210",   # 静岡市
    28: "281",    # 神戸市
    32: "32201",  # 松江市
    39: "39201",  # 高知市
}
EXCLUDED_CITY_PREFIXES_2021 = {
    4: ("041",),     # 宮城県（仙台市を除く）
    21: ("21201",),  # 岐阜県（岐阜市を除く）
    25: (),          # 滋賀県
    47: ("47201",),  # 沖縄県（那覇市を除く）
}


def _check_terms(temp_dir: Path) -> None:
    for year, expected_sha256 in TERMS_SHA256.items():
        reign_year = year - 2018
        terms_url = TERMS_URL_TEMPLATE.format(reign_year=reign_year)
        terms = download(terms_url, temp_dir / f"terms-{year}.xlsx")
        if terms["sha256"] != expected_sha256:
            raise ValueError(f"{year}年度福祉施設の利用条件表が更新されました。公開・商用利用の範囲を確認してください: {terms_url}")


def _download_prefecture(year: int, pref: int, dest: Path) -> Path:
    """1県分の配布ファイルからGeoJSONを取り出す。"""
    name = f"P14-{year % 100}_{pref:02d}"
    geojson_path = dest / f"{name}.geojson"
    if geojson_path.exists() and recorded(dest, [geojson_path]):
        return geojson_path

    forget(dest, [geojson_path])
    archive_name = f"{name}_GML"
    with TemporaryDirectory(dir=dest) as temp_dir:
        archive_path = Path(temp_dir) / f"{archive_name}.zip"
        source = download(URL_TEMPLATE.format(edition=year % 100, pref=pref), archive_path)
        extracted = Path(temp_dir) / geojson_path.name
        member = f"{archive_name}/{geojson_path.name}" if year == 2023 else geojson_path.name
        with zipfile.ZipFile(archive_path) as archive:
            with archive.open(member) as src, extracted.open("wb") as dst:
                shutil.copyfileobj(src, dst)
        extracted.replace(geojson_path)

    record(dest, [{**source, "page_url": PAGE_URLS[year], "paths": [str(geojson_path)]}])
    return geojson_path


def _is_reusable(year: int, pref: int, city_code: str) -> bool:
    if year == 2023:
        return city_code not in EXCLUDED_CITIES_2023
    if pref in INCLUDED_CITY_PREFIXES_2021:
        return city_code.startswith(INCLUDED_CITY_PREFIXES_2021[pref])
    return not city_code.startswith(EXCLUDED_CITY_PREFIXES_2021[pref])


def download_welfare(dest_dir: str) -> None:
    """利用条件を確認し、県ごとに2023年度または2021年度のGeoJSONを統合する。"""
    dest = Path(dest_dir) / "reusable"
    dest.mkdir(parents=True, exist_ok=True)
    districts = {
        2023: [pref for pref in range(1, 48) if pref not in EXCLUDED_PREFECTURES_2023],
        2021: sorted(INCLUDED_CITY_PREFIXES_2021.keys() | EXCLUDED_CITY_PREFIXES_2021.keys()),
    }

    with TemporaryDirectory(dir=dest) as temp_dir:
        _check_terms(Path(temp_dir))
        features: list[dict] = []
        crs = None
        for year, prefectures in districts.items():
            edition_start = len(features)
            for pref in prefectures:
                geojson_path = _download_prefecture(year, pref, dest)
                with geojson_path.open(encoding="utf-8") as file:
                    data = json.load(file)
                crs = crs or data["crs"]
                if data["crs"] != crs:
                    raise ValueError(f"福祉施設の座標参照系が異なります: {geojson_path}")

                prefecture_start = len(features)
                for feature in data["features"]:
                    properties = feature["properties"]
                    city_code = properties["P14_003"]
                    if (
                        not isinstance(city_code, str)
                        or len(city_code) != 5
                        or not city_code.isascii()
                        or not city_code.isdecimal()
                    ):
                        raise ValueError(f"福祉施設の行政区域コードが不正です: {geojson_path}: {city_code!r}")
                    if not city_code.startswith(f"{pref:02d}"):
                        raise ValueError(f"福祉施設の行政区域コードが都道府県と一致しません: {geojson_path}: {city_code!r}")
                    if not _is_reusable(year, pref, city_code):
                        continue
                    properties["source_path"] = str(geojson_path)
                    features.append(feature)
                if len(features) == prefecture_start:
                    raise ValueError(f"対象となる福祉施設がありません: {geojson_path}")
            logger.info("  welfare data ready for %d (%d prefectures, %d features)",
                        year, len(prefectures), len(features) - edition_start)

        merged = Path(temp_dir) / MERGED_GEOJSON
        with merged.open("w", encoding="utf-8") as file:
            json.dump({"type": "FeatureCollection", "crs": crs, "features": features}, file, ensure_ascii=False)
        merged.replace(dest / MERGED_GEOJSON)
