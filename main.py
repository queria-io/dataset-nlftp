"""国土数値情報データパイプライン。

1. administrative_boundary: 行政区域データ取得 (N03、過去年を含む)
2. mt_city:                 市区町村マスタ取得 (ABR)
3. future_population:       将来推計人口メッシュ取得 (1kmメッシュ R6推計)
4. future_population_500m:  将来推計人口メッシュ取得 (500mメッシュ R6推計)
5. future_population_250m:  将来推計人口メッシュ取得 (250mメッシュ R6推計)
6. railway:                 鉄道データ取得 (N02 駅・路線)
7. medical:                 医療機関データ取得 (P04)
8. school:                  学校データ取得 (P29)
9. transit:                 バス停留所・バスルート取得 (P11 / N07)
10. flood:                  洪水浸水想定区域データ取得 (A31a)
11. landuse:                土地利用細分メッシュ取得 (L03-b-u)
12. station_passenger:      駅別乗降客数取得 (S12)
13. welfare:                福祉施設データ取得 (P14)
14. zoning:                 用途地域データ取得 (A29)
15. school_district:        通学区域データ取得 (A27 小学校区 / A32 中学校区)
16. tsunami:                津波浸水想定データ取得 (A40)
17. landslide:              土砂災害警戒区域データ取得 (A33)
18. storm_surge:            高潮浸水想定区域データ取得 (A49)
19. medical_area:           医療圏データ取得 (A38)
20. public_facility:        市町村役場等及び公的集会施設データ取得 (P05)
21. did:                    人口集中地区データ取得 (A16)
22. pluvial_flood:          雨水出水（内水）浸水想定区域データ取得 (A51)
23. multi_stage_flood:      多段階浸水想定データ取得 (A53)
24. depopulated_area:       過疎地域データ取得 (A17)
25. steep_slope:            急傾斜地崩壊危険区域データ取得 (A47)
26. landslide_prevention:   地すべり防止区域データ取得 (A46)
27. sabo:                   砂防指定地データ取得 (A52)
28. disaster_risk_area:     災害危険区域データ取得 (A48)
29. special_soil_area:      特殊土壌地帯データ取得 (A23)
30. specified_rural_area:   特定農山村地域データ取得 (A25)
31. lowland:                低位地帯データ取得 (G08)
32. large_fill:             大規模盛土造成地データ取得 (A54)
33. lake:                   湖沼データ取得 (W09)
34. metropolitan_area:      三大都市圏計画区域データ取得 (A03)
35. isj:                    位置参照情報取得 (街区レベル / 大字・町丁目レベル)
36. terrain:                標高・傾斜度メッシュデータ取得 (G04-a)
37. natural_park:           自然公園地域データ取得 (A10)
38. airport:                空港データ取得 (C28)
39. historic_district:      伝統的建造物群保存地区データ取得 (A43)
40. port:                   港湾間流通量・海上経路データ取得 (S10a)
41. national_forest:        国有林野データ取得 (A45)
42. agricultural_area:      農業地域データ取得 (A12)
43. dbt:                    dbt ビルド
"""

import logging

from dbt.cli.main import dbtRunner

from pipelines.administrative_boundary import download_administrative_boundary
from pipelines.administrative_boundary_history import (
    download_administrative_boundary_history,
    history_skipped,
)
from pipelines.agricultural_area import download_agricultural_area
from pipelines.airport import download_airport
from pipelines.depopulated_area import download_depopulated_area
from pipelines.did import download_did
from pipelines.disaster_risk_area import download_disaster_risk_area
from pipelines.flood import download_flood, flood_skipped
from pipelines.future_population import (
    download_future_population,
    download_future_population_250m,
    download_future_population_500m,
)
from pipelines.historic_district import download_historic_district
from pipelines.isj import download_isj
from pipelines.lake import download_lake
from pipelines.landslide import download_landslide
from pipelines.landslide_prevention import download_landslide_prevention
from pipelines.landuse import download_landuse
from pipelines.large_fill import download_large_fill
from pipelines.lowland import download_lowland
from pipelines.medical import download_medical
from pipelines.medical_area import download_medical_area
from pipelines.metropolitan_area import download_metropolitan_area
from pipelines.mt_city import extract_mt_city
from pipelines.multi_stage_flood import download_multi_stage_flood
from pipelines.national_forest import download_national_forest
from pipelines.natural_park import download_natural_park
from pipelines.pluvial_flood import download_pluvial_flood
from pipelines.port import download_port
from pipelines.public_facility import download_public_facility
from pipelines.railway import download_railway
from pipelines.rename_published import rename_published
from pipelines.region_designation import (
    download_special_soil_area,
    download_specified_rural_area,
)
from pipelines.sabo import download_sabo
from pipelines.school import download_school
from pipelines.school_district import download_school_district
from pipelines.station_passenger import download_station_passenger
from pipelines.steep_slope import download_steep_slope
from pipelines.storm_surge import download_storm_surge
from pipelines.terrain import download_terrain
from pipelines.transit import download_transit
from pipelines.tsunami import download_tsunami
from pipelines.welfare import download_welfare
from pipelines.zoning import download_zoning

logger = logging.getLogger("pipelines")


def dbt_build():
    dbt = dbtRunner()

    result = dbt.invoke(["deps"])
    if not result.success:
        raise SystemExit("dbt deps failed")

    # 洪水データスキップ時は flood タグの raw を除外してビルドする
    # （カタログ上の既存の raw テーブルはそのまま維持され、stg 以降はそこから作り直す）
    build_args = ["build"]
    skipped = []
    if flood_skipped():
        skipped.append("tag:flood,path:models/hazard/raw")
    # 行政区域の過去年も同じ（過去年は変わらないので手元で一度作れば足りる）
    if history_skipped():
        skipped.append("tag:n03_history,path:models/boundary/raw")
    if skipped:
        build_args += ["--exclude", *skipped]

    result = dbt.invoke(build_args)
    if not result.success:
        raise SystemExit("dbt build failed")

    result = dbt.invoke(["docs", "generate"])
    if not result.success:
        raise SystemExit("dbt docs generate failed")


def main():
    # 公開中の isj.block_history を新しい名前で写し、過去の版の取り直しを省く。初回の公開の後に消す
    rename_published()

    # 1. 行政区域データ (国土数値情報 N03)
    logger.info("1/43: administrative_boundary (行政区域データ)")
    download_administrative_boundary("data/administrative_boundary")
    # 過去年（2015〜2025）
    download_administrative_boundary_history("data/administrative_boundary_history")

    # 2. 市区町村マスタ (アドレス・ベース・レジストリ)
    logger.info("2/43: mt_city (市区町村マスタ)")
    extract_mt_city("data/mt_city")

    # 3. 将来推計人口メッシュ (国土数値情報 1kmメッシュ R6推計)
    logger.info("3/43: future_population (将来推計人口メッシュ)")
    download_future_population("data/future_population")

    # 4. 将来推計人口メッシュ (国土数値情報 500mメッシュ R6推計)
    logger.info("4/43: future_population_500m (将来推計人口メッシュ 500m)")
    download_future_population_500m("data/future_population_500m")

    # 5. 将来推計人口メッシュ (国土数値情報 250mメッシュ R6推計)
    logger.info("5/43: future_population_250m (将来推計人口メッシュ 250m)")
    download_future_population_250m("data/future_population_250m")

    # 6. 鉄道データ (国土数値情報 N02 駅・路線)
    logger.info("6/43: railway (鉄道データ)")
    download_railway("data/railway")

    # 7. 医療機関データ (国土数値情報 P04)
    logger.info("7/43: medical (医療機関データ)")
    download_medical("data/medical")

    # 8. 学校データ (国土数値情報 P29)
    logger.info("8/43: school (学校データ)")
    download_school("data/school")

    # 9. バス停留所・バスルート (国土数値情報 P11 / N07)
    logger.info("9/43: transit (バス停留所・バスルート)")
    download_transit("data/transit")

    # 10. 洪水浸水想定区域データ (国土数値情報 A31a)
    logger.info("10/43: flood (洪水浸水想定区域データ)")
    download_flood("data/flood")

    # 11. 都市地域土地利用細分メッシュ (国土数値情報 L03-b-u)
    logger.info("11/43: landuse (土地利用細分メッシュ)")
    download_landuse("data/landuse")

    # 12. 駅別乗降客数 (国土数値情報 S12)
    logger.info("12/43: station_passenger (駅別乗降客数)")
    download_station_passenger("data/station_passenger")

    # 13. 福祉施設データ (国土数値情報 P14)
    logger.info("13/43: welfare (福祉施設データ)")
    download_welfare("data/welfare")

    # 14. 用途地域データ (国土数値情報 A29)
    logger.info("14/43: zoning (用途地域データ)")
    download_zoning("data/zoning")

    # 15. 通学区域データ (国土数値情報 A27 小学校区 / A32 中学校区)
    logger.info("15/43: school_district (通学区域データ)")
    download_school_district("data/school_district")

    # 16. 津波浸水想定データ (国土数値情報 A40)
    logger.info("16/43: tsunami (津波浸水想定データ)")
    download_tsunami("data/tsunami")

    # 17. 土砂災害警戒区域データ (国土数値情報 A33)
    logger.info("17/43: landslide (土砂災害警戒区域データ)")
    download_landslide("data/landslide")

    # 18. 高潮浸水想定区域データ (国土数値情報 A49)
    logger.info("18/43: storm_surge (高潮浸水想定区域データ)")
    download_storm_surge("data/storm_surge")

    # 19. 医療圏データ (国土数値情報 A38)
    logger.info("19/43: medical_area (医療圏データ)")
    download_medical_area("data/medical_area")

    # 20. 市町村役場等及び公的集会施設データ (国土数値情報 P05)
    logger.info("20/43: public_facility (市町村役場等及び公的集会施設データ)")
    download_public_facility("data/public_facility")

    # 21. 人口集中地区データ (国土数値情報 A16)
    logger.info("21/43: did (人口集中地区データ)")
    download_did("data/did")

    # 22. 雨水出水（内水）浸水想定区域データ (国土数値情報 A51)
    logger.info("22/43: pluvial_flood (雨水出水（内水）浸水想定区域データ)")
    download_pluvial_flood("data/pluvial_flood")

    # 23. 多段階浸水想定データ (国土数値情報 A53)
    logger.info("23/43: multi_stage_flood (多段階浸水想定データ)")
    download_multi_stage_flood("data/multi_stage_flood")

    # 24. 過疎地域データ (国土数値情報 A17)
    logger.info("24/43: depopulated_area (過疎地域データ)")
    download_depopulated_area("data/depopulated_area")

    # 25. 急傾斜地崩壊危険区域データ (国土数値情報 A47)
    logger.info("25/43: steep_slope (急傾斜地崩壊危険区域データ)")
    download_steep_slope("data/steep_slope")

    # 26. 地すべり防止区域データ (国土数値情報 A46)
    logger.info("26/43: landslide_prevention (地すべり防止区域データ)")
    download_landslide_prevention("data/landslide_prevention")

    # 27. 砂防指定地データ (国土数値情報 A52)
    logger.info("27/43: sabo (砂防指定地データ)")
    download_sabo("data/sabo")

    # 28. 災害危険区域データ (国土数値情報 A48)
    logger.info("28/43: disaster_risk_area (災害危険区域データ)")
    download_disaster_risk_area("data/disaster_risk_area")

    # 29. 特殊土壌地帯データ (国土数値情報 A23)
    logger.info("29/43: special_soil_area (特殊土壌地帯データ)")
    download_special_soil_area("data/special_soil_area")

    # 30. 特定農山村地域データ (国土数値情報 A25)
    logger.info("30/43: specified_rural_area (特定農山村地域データ)")
    download_specified_rural_area("data/specified_rural_area")

    # 31. 低位地帯データ (国土数値情報 G08)
    logger.info("31/43: lowland (低位地帯データ)")
    download_lowland("data/lowland")

    # 32. 大規模盛土造成地データ (国土数値情報 A54)
    logger.info("32/43: large_fill (大規模盛土造成地データ)")
    download_large_fill("data/large_fill")

    # 33. 湖沼データ (国土数値情報 W09)
    logger.info("33/43: lake (湖沼データ)")
    download_lake("data/lake")

    # 34. 三大都市圏計画区域データ (国土数値情報 A03)
    logger.info("34/43: metropolitan_area (三大都市圏計画区域データ)")
    download_metropolitan_area("data/metropolitan_area")

    # 35. 位置参照情報 (街区レベル / 大字・町丁目レベル)
    logger.info("35/43: isj (位置参照情報)")
    download_isj("data/isj")

    # 36. 標高・傾斜度3次メッシュデータ (国土数値情報 G04-a)
    logger.info("36/43: terrain (標高・傾斜度メッシュデータ)")
    download_terrain("data/terrain")

    # 37. 自然公園地域データ (国土数値情報 A10)
    logger.info("37/43: natural_park (自然公園地域データ)")
    download_natural_park("data/natural_park")

    # 38. 空港データ (国土数値情報 C28)
    logger.info("38/43: airport (空港データ)")
    download_airport("data/airport")

    # 39. 伝統的建造物群保存地区データ (国土数値情報 A43)
    logger.info("39/43: historic_district (伝統的建造物群保存地区データ)")
    download_historic_district("data/historic_district")

    # 40. 港湾間流通量・海上経路データ (国土数値情報 S10a)
    logger.info("40/43: port (港湾間流通量・海上経路データ)")
    download_port("data/port")

    # 41. 国有林野データ (国土数値情報 A45)
    logger.info("41/43: national_forest (国有林野データ)")
    download_national_forest("data/national_forest")

    # 42. 農業地域データ (国土数値情報 A12)
    logger.info("42/43: agricultural_area (農業地域データ)")
    download_agricultural_area("data/agricultural_area")

    # 43. dbt ビルド
    logger.info("43/43: dbt build")
    dbt_build()


if __name__ == "__main__":
    main()
