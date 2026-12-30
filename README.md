# 国土数値情報

国土交通省の国土数値情報と位置参照情報の GIS データを、SQL で検索・集計できるテーブルにしたデータセットです。行政区域の境界、人口集中地区、将来推計人口のメッシュ、鉄道・駅・バス、医療機関・学校・福祉施設、洪水・津波・土砂災害などのハザード、用途地域・通学区域・医療圏、街区と大字・町丁目の代表点を収録しています。

## 出典と利用条件

次のデータを加工して作成しています。

- 「国土数値情報（行政区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N03-2025.html）
- 「国土数値情報（人口集中地区データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A16-2020.html）
- 「国土数値情報（1kmメッシュ別将来推計人口データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-mesh1000r6.html）
- 「国土数値情報（500mメッシュ別将来推計人口データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-mesh500r6.html）
- 「国土数値情報（250mメッシュ別将来推計人口データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-mesh250r6.html）
- 「国土数値情報（鉄道データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N02-2024.html）
- 「国土数値情報（空港データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-C28-2021.html）
- 「国土数値情報（港湾間流通量・海上経路データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-S10a-2016.html）
- 「国土数値情報（医療機関データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P04-v3_0.html）
- 「国土数値情報（医療圏データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A38-2020.html）
- 「国土数値情報（学校データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P29-2023.html）
- 「国土数値情報（バス停留所データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P11-v3_0.html）
- 「国土数値情報（バスルートデータ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N07-2022.html）
- 「国土数値情報（洪水浸水想定区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A31a-2025.html）
- 「国土数値情報（雨水出水浸水想定区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A51-2025.html）
- 「国土数値情報（多段階浸水想定データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A53-2025.html）
- 「国土数値情報（津波浸水想定データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A40-2024.html）
- 「国土数値情報（土砂災害警戒区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A33-2025.html）
- 「国土数値情報（急傾斜地崩壊危険区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A47-2021.html）
- 「国土数値情報（地すべり防止区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A46-2021.html）
- 「国土数値情報（砂防指定地データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A52-2023.html）
- 「国土数値情報（低位地帯データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G08-2015.html）
- 「国土数値情報（大規模盛土造成地データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A54-2023.html）
- 「国土数値情報（高潮浸水想定区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A49-2024.html）
- 「国土数値情報（都市地域土地利用細分メッシュデータ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-L03-b-u-v3_1.html）
- 「国土数値情報（福祉施設データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P14-2023.html）
- 「国土数値情報（市町村役場等及び公的集会施設データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P05-2022.html）
- 「国土数値情報（用途地域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A29-v2_1.html）
- 「国土数値情報（伝統的建造物群保存地区データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A43.html）
- 「国土数値情報（小学校区データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A27-2023.html）
- 「国土数値情報（中学校区データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A32-2023.html）
- 「国土数値情報（過疎地域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A17-2017.html）
- 「国土数値情報（農業地域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A12.html）
- 「国土数値情報（国有林野データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A45.html）
- 「国土数値情報（自然公園地域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A10-2015.html）
- 「国土数値情報（特殊土壌地帯データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A23-2016.html）
- 「国土数値情報（特定農山村地域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A25-2016.html）
- 「国土数値情報（湖沼データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-W09-2005.html）
- 「国土数値情報（標高・傾斜度3次メッシュデータ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G04-a.html）
- 「国土数値情報（三大都市圏計画区域データ）」（国土交通省）（https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A03-2025.html）
- 「アドレス・ベース・レジストリ（市区町村マスタデータ）」（デジタル庁）（https://dataset.address-br.digital.go.jp/）
- 「街区レベル位置参照情報」「大字・町丁目レベル位置参照情報」（国土交通省）（https://nlftp.mlit.go.jp/isj/）

国土数値情報の利用約款および政府標準利用規約（第2.0版）に従う。出典データは加工して利用している。洪水浸水想定区域データ（A31a、2021年度以降版）とバスルートデータ（N07、令和4年度版）のライセンスは CC BY 4.0。バス停留所データ（P11）は第3.0版（令和4年度）のみが国土数値情報ダウンロードサイトコンテンツ利用規約に基づくオープンデータで、第2.0版（平成22年度）は非商用のため使用していない。都市地域土地利用細分メッシュデータ（L03-b-u）は令和3年度版・平成28年度版が利用規約に基づくオープンデータ、それ以前の版も商用可。

用途地域データ（A29）は国土数値情報の利用約款に加えて各市区町村が定めた利用条件が適用されるため、提供元が配布する「公開に関する利用条件」で「オープンデータ公開可」とされた市区町村のみを収録している。

津波浸水想定（A40）は国土数値情報の利用約款に加え、各配布版に記載された都道府県別の利用条件に従う。オープンデータと、商用利用・再配信に必要な条件を確認したファイルを収録する。条件付公開のファイルを利用する場合は、下記の都道府県の規約・解説も参照する。

- 宮城県（2022年度） [宮城県及び市町村共同オープンデータポータルサイト利用規約](https://miyagi.dataeye.jp/pages/terms)（CC BY 4.0）
- 千葉県（2018年度） [津波浸水想定について（解説）](https://www.pref.chiba.lg.jp/kendosei/documents/tunami-kaisetusho.pdf)
- 三重県（2016年度） [三重県オープンデータ利用規約](https://odcs.bodik.jp/240001/tos/)（CC BY 4.0）
- 島根県（2017・2024年度） [島根県オープンデータポータルサイト利用規約](https://shimane-opendata.jp/pages/terms)（CC BY 4.0）
- 大分県（2016年度） [大分県オープンデータ利用規約](https://odcs.bodik.jp/440001/tos/)（CC BY 4.0）

土砂災害警戒区域（A33、2025年度版）は CC BY 4.0（一部制限）で、国土数値情報の利用約款に加えて各都道府県が定めた利用条件が適用される。配布ページで「オープンデータとしての利用可（商用利用可・再配信可）」とされた41都道府県と、「条件付公開」のうち追加の利用条件が商用利用・再配信を制限しない5県（神奈川・和歌山・鳥取・広島・長崎）を収録する。5県の追加の条件は、申請や土砂災害防止法に基づく申請の根拠資料に使えないこと、位置が概略であること、出典を示すことで、提供元の「国土数値情報（土砂災害警戒区域）データの公開条件」（https://nlftp.mlit.go.jp/ksj/gml/codelist/A33_permision_R7.xlsx）に書かれている。商用利用不可の京都府は収録していない。鳥取県のデータは鳥取県オープンデータポータルサイト（土砂災害警戒区域等データ）（鳥取県、CC BY 2.1 JP）を、広島県のデータは土砂災害ポータルひろしま・広島県 Dobox（広島県、CC BY）で公開されているデータを、提供元が加工したもの。

急傾斜地崩壊危険区域（A47、2021年度）は CC BY 4.0（一部制限）で、国土数値情報の利用約款と都道府県別の利用条件が適用される。オープンデータと、再利用条件を確認したポリゴンを収録する。各都府県の注意事項は [提供元の利用条件一覧](https://nlftp.mlit.go.jp/ksj/gml/codelist/R6_Terms_of_Use_Steep_slope.xlsx) を参照する。

地すべり防止区域（A46、2021年度）は CC BY 4.0（一部制限）で、国土数値情報の利用約款に加えて各都道府県が定めた利用条件が適用される。公開条件は都道府県 × 所管省庁（国土交通省・農林水産省農村振興局・林野庁）の単位で決まるため、オープンデータ公開の79組と、下記の利用条件を確認した条件付き公開の22組を収録する。[都道府県別の利用条件表](https://nlftp.mlit.go.jp/ksj/gml/codelist/R6_Terms_of_Use_Landslide.xlsx)

砂防指定地（A52、2023年度）は CC BY 4.0。都道府県ごとの公開条件は付かないが、宅地建物取引業法に基づく重要事項説明等の根拠や、申請資料・根拠を示す必要がある資料への利用はできない。

高潮浸水想定区域（A49、2024年度版）は CC BY 4.0（一部制限）で、国土数値情報の利用約款に加えて各都道府県が定めた利用条件が適用される。各配布年度の利用条件を照合し、千葉県の東京湾沿岸（2020年度）と香川県（2022年度）の条件付き公開分を収録する。再配布時は出典「国土数値情報（高潮浸水想定区域）」と加工者名を表示し、免責と地図精度による適用限界を利用者に伝える。千葉県のデータは県の説明資料を確認する。香川県は利用に伴う損害等について責任を負わない。 [千葉県の説明資料](https://www.pref.chiba.lg.jp/kakan/shinsui/documents/setsumeisiryou.pdf) · [香川県の利用条件](https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A49-2022.html)

人口集中地区データ（A16）は整備年度によって使用許諾条件が分かれ、1995年（平成7年）以降の版が商用可、それ以前は非商用。収録しているのは令和2年国勢調査に基づく版（A16-20）のみ。

雨水出水（内水）浸水想定区域（A51、2025年度版）は CC BY 4.0 で、都道府県・市区町村ごとの利用条件は付されていない。

多段階浸水想定（A53、2025年度版）は CC BY 4.0 で、都道府県・市区町村ごとの利用条件は付されていない。

医療圏データ（A38、2020年度版）は CC BY 4.0 で、都道府県ごとの利用条件は付されていない。

福祉施設データ（P14）は CC BY 4.0（一部制限）です。[2023年度の利用条件表](https://nlftp.mlit.go.jp/ksj/gml/codelist/R5_Terms_of_Use_WelfareInstitution.xlsx)で個別の公開・商用利用条件がある自治体を除き、26都道府県を収録しています。埼玉県は川口市を、愛知県は岡崎市と豊田市を除きます。他の8県では、[2021年度の利用条件表](https://nlftp.mlit.go.jp/ksj/gml/codelist/R3_Terms_of_Use_WelfareInstitution.xlsx)で公開可・商用利用可と明記され、付帯条件のない地域を収録しています。

市町村役場等及び公的集会施設データ（P05、2022年版）は CC BY 4.0 で、市区町村ごとの利用条件は付されていない。同種の市区町村役場データ（P34、2014年版）は非商用のため使用していない。

小学校区データ（A27）・中学校区データ（A32）は CC BY 4.0（一部制限）で、用途地域データと同じく各市区町村が定めた利用条件が適用される。提供元が配布する「公開に関する利用条件」で利用条件が「オープンデータ公開」とされた市区町村のみを収録している。

過疎地域データ（A17、2017年（平成29年）版）は商用可で、都道府県・市区町村ごとの利用条件は付されていない。

特殊土壌地帯データ（A23）・特定農山村地域データ（A25）（いずれも2016年（平成28年）版）は商用可で、都道府県・市区町村ごとの利用条件は付されていない。

自然公園地域データ（A10、2015年度版）は CC BY 4.0（一部制限）で、制限は岡山県のみ非商用。岡山県は収録していない。

農業地域データ（A12、2015年度版）は CC BY 4.0（一部制限）で、制限は岡山県のみ非商用。岡山県は収録していない。

国有林野データ（A45、2019年度版）は CC BY 4.0 で、都道府県ごとの利用条件は付されていない。

- 国土数値情報 利用約款: https://nlftp.mlit.go.jp/ksj/other/agreement.html

## テーブル

| テーブル | 内容 |
| --- | --- |
| `airport.airports` | 空港 |
| `airport.traffic_by_airport_annual` | 空港の着陸回数・乗降客数 |
| `airport.source_file` | 取得したファイル（空港） |
| `boundary.municipalities_wards_merged` | 市区町村境界（政令市統合） |
| `boundary.densely_inhabited_districts` | 人口集中地区（DID） |
| `boundary.municipalities` | 市区町村境界 |
| `boundary.municipalities_history` | 市区町村境界（2015〜2025 年の各年版） |
| `boundary.prefectures_thinned` | 都道府県境界（間引きのみ） |
| `boundary.prefectures` | 都道府県境界 |
| `boundary.source_file` | 取得したファイル（行政区域） |
| `education.elementary_school_districts` | 小学校区 |
| `education.junior_high_school_districts` | 中学校区 |
| `facility.medical_institutions` | 医療機関 |
| `facility.public_facilities` | 市町村役場等及び公的集会施設 |
| `facility.schools` | 学校 |
| `facility.source_file` | 取得したファイル（医療機関・学校・福祉施設・市町村役場等） |
| `facility.welfare_facilities` | 福祉施設 |
| `hazard.disaster_risk_areas` | 災害危険区域 |
| `hazard.flood_inundation_areas` | 洪水浸水想定区域（想定最大規模） |
| `hazard.flood_duration_areas` | 洪水浸水想定区域の浸水継続時間 |
| `hazard.flood_collapse_areas` | 家屋倒壊等氾濫想定区域（氾濫流・河岸侵食） |
| `hazard.landslide_hazard_areas` | 土砂災害警戒区域 |
| `hazard.landslide_prevention_zones` | 地すべり防止区域 |
| `hazard.large_fill_areas` | 大規模盛土造成地 |
| `hazard.low_lying_areas` | 低位地帯 |
| `hazard.multi_stage_flood_inundation_areas` | 多段階浸水想定 |
| `hazard.pluvial_flood_inundation_areas` | 雨水出水（内水）浸水想定区域 |
| `hazard.sabo_designated_areas` | 砂防指定地 |
| `hazard.steep_slope_hazard_zones` | 急傾斜地崩壊危険区域 |
| `hazard.storm_surge_inundation_areas` | 高潮浸水想定区域 |
| `hazard.tsunami_inundation_areas` | 津波浸水想定 |
| `location_reference.blocks_history` | 街区レベル位置参照情報（過去の版を含む） |
| `location_reference.blocks` | 街区レベル位置参照情報 |
| `location_reference.larger_section_towns` | 大字・町丁目レベル位置参照情報 |
| `landuse.agricultural_areas` | 農業地域・農用地区域 |
| `landuse.land_use_by_mesh_100m` | 土地利用細分メッシュ（100m） |
| `landuse.national_forest_subcompartments` | 国有林野の小班 |
| `landuse.source_file` | 取得したファイル（農業地域・国有林野） |
| `medical.municipality_medical_areas` | 医療圏の構成市区町村 |
| `medical.secondary_medical_areas` | 二次医療圏 |
| `medical.tertiary_medical_areas` | 三次医療圏 |
| `population.future_population_by_mesh_250m` | 将来推計人口（250mメッシュ） |
| `population.future_population_by_mesh_500m` | 将来推計人口（500mメッシュ） |
| `population.future_population_by_mesh_1km` | 将来推計人口（1kmメッシュ） |
| `population.future_population_by_city` | 将来推計人口（市区町村別） |
| `port.flows` | 港湾間流通量 |
| `port.flows_by_category` | 港湾間流通量（品種別） |
| `port.sea_routes` | 海上定期便の航路 |
| `port.source_file` | 取得したファイル（港湾間流通量・海上経路） |
| `railway.lines` | 鉄道路線 |
| `railway.passengers_by_station_annual` | 駅別乗降客数 |
| `railway.stations` | 駅 |
| `railway.source_file` | 取得したファイル（鉄道） |
| `region.depopulated_areas` | 過疎地域 |
| `region.metropolitan_areas` | 三大都市圏計画区域 |
| `region.natural_park_areas` | 自然公園地域 |
| `region.special_soil_areas` | 特殊土壌地帯 |
| `region.specified_rural_areas` | 特定農山村地域 |
| `terrain.elevation_slope_by_mesh_1km` | 標高・傾斜度（3次メッシュ） |
| `terrain.source_file` | 取得したファイル（標高・傾斜度） |
| `transit.bus_routes` | バスルート |
| `transit.bus_stops` | バス停留所 |
| `transit.source_file` | 取得したファイル（バス停留所） |
| `water.lakes` | 湖沼 |
| `water.source_file` | 取得したファイル（湖沼） |
| `zoning.historic_districts` | 伝統的建造物群保存地区 |
| `zoning.use_districts` | 用途地域 |

## 使い方

市区町村の境界を地図に表示する（政令指定都市は区ごとです）:

```sql
SELECT city_code, city_and_county, ward, geometry
FROM nlftp.boundary.municipalities
WHERE prefecture_code = '13';
```

日野市役所から半径 2km にある駅を出す:

```sql
SELECT s.station_name, s.operator,
       round(ST_Distance_Sphere(s.geometry, f.geometry)) AS meters
FROM nlftp.railway.stations AS s, nlftp.facility.public_facilities AS f
WHERE f.facility_name = '日野市役所'
  AND ST_Distance_Sphere(s.geometry, f.geometry) < 2000
ORDER BY meters;
```

各行をどのファイルから作ったかを確認する（`source_sha256` を持つテーブル: boundary.municipalities・facility.medical_institutions・facility.schools・facility.welfare_facilities・facility.public_facilities・landuse.agricultural_areas・landuse.national_forest_subcompartments・railway.stations・terrain.elevation_slope_by_mesh_1km・transit.bus_stops・water.lakes）:

```sql
SELECT s.station_name, f.url, f.page_url, f.retrieved_at
FROM nlftp.railway.stations AS s
JOIN nlftp.railway.source_file AS f ON f.sha256 = s.source_sha256
LIMIT 5;
```

ハザードのテーブルの多くは、提供元がオープンデータとした地域だけを収録しています。行が無い場所は「区域が無い」ではなく「収録していない」場合を含むので、各テーブルの説明で収録範囲を確認してください。空間 SQL の書き方は [地理データ(GEOMETRY)を扱う](docs/spatial.md) にあります。

## airport.airports

公共用空港・飛行場の区域、標点、ターミナルビルの位置。C28（令和3年版・2021年12月31日時点）の空港データ。2021年版以降の更新は反映されていない。1 行 = 1 空港（福岡空港の奈多地区のように、原典で別の標点を持つ区域は別の行）。

- airport_id: 空港ID（標点の ID。C28_101 から「#」を除いたもの。原典の C28_000 は空港区域の面の部品ごとに枝番が付くため、標点を空港の単位にした）
- airport_name: 空港名（C28_005）
- city_code: 行政区域コード（C28_001。5 桁）
- airport_class_code: 空港種別コード（C28_003。1=拠点空港（会社管理）、2=拠点空港（国管理空港）、3=拠点空港（特定地方管理空港）、4=地方管理空港、5=その他の空港、6=共用空港）
- airport_class: 空港種別
- service_status: 供用中・休止中の区別（C28_004。令和3年版の値は供用中・休止中のみ）
- owner_code: 設置者コード（C28_006）
- owner: 設置者
- manager_code: 管理者コード（C28_007）
- manager: 管理者
- designation_status: 特定飛行場の指定状況（C28_008）
- operating_start: 運用開始時刻（C28_009。HHMM。24 時間運用は 0000）
- operating_end: 運用終了時刻（C28_010。HHMM。24 時間運用は 2400）
- regular_flight_code: 定期便コード（C28_011。1=ジェット定期便、2=プロペラ定期便、3=定期便なし）
- regular_flight: 定期便の有無
- runway_lengths_m: 滑走路延長（C28_012。滑走路ごとの長さの配列）
- runway_widths_m: 滑走路幅（C28_013。滑走路ごとの幅の配列）
- geometry: 空港区域（EPSG:6668 / JGD2011。部品の面を 1 つにまとめたもの）
- reference_point: 標点（EPSG:6668 / JGD2011）
- terminal_building_point: ターミナルビル位置（EPSG:6668 / JGD2011）
- source_sha256: この行を読んだファイルの SHA-256（airport.source_file の sha256 に当たる）

## airport.traffic_by_airport_annual

空港ごとの 1日あたりの着陸回数と乗降客数。C28（令和3年版）の調査内容。1 行 = 1 空港 × 1 年。1 年間の合計を 365 で割った整数で、調査年は 1981〜2021 年だが空港によって調査のある年が違う。福岡空港（奈多地区）は福岡空港と同じ調査内容を指すため、同じ値が 2 空港に入る（空港をまたいで合計するときは二重に数えない）。

- airport_id: 空港ID（airport.airports の airport_id）
- airport_name: 空港名
- year: 調査年（C28_014。西暦）
- landings_per_day: 1日あたりの着陸回数（C28_015）
- passengers_per_day: 1日あたりの乗降客数（C28_016）

## airport.source_file

国土数値情報ダウンロードサイトから取得した空港データの zip の一覧。1 行 = 1 ファイル。

## boundary.prefectures

都道府県の行政区域境界ポリゴン。N03（令和7年）の行政区域データを都道府県単位で集約したもの。

- prefecture_code: 都道府県コード（2桁）
- prefecture: 都道府県名
- geometry: 境界ポリゴン（EPSG:4612 / JGD2011）

## boundary.municipalities

市区町村の行政区域境界ポリゴン。N03（令和7年）の行政区域データを市区町村単位で集約したもの。同一自治体の飛び地等は ST_Union_Agg で統合済み。政令指定都市は区単位で収録され、行政区名を ward に持つ。

- city_code: 全国地方公共団体コード（5桁、都道府県2桁 + 市区町村3桁）
- prefecture_code: 都道府県コード（2桁）
- prefecture: 都道府県名
- county: 郡名
- city_and_county: 市区町村名
- ward: 行政区名（政令指定都市のみ。他は NULL）
- geometry: 境界ポリゴン（EPSG:4612 / JGD2011）

## boundary.municipalities_history

市区町村境界の各年版。N03 の 2015〜2025 年（各年 1 月 1 日時点）の行政区域データを、年ごとに boundary.municipalities と同じ手順で市区町村単位にまとめたもの。1 行 = 1 年の 1 市区町村。政令指定都市は区単位。

- year・reference_date: 年と基準日（その年の 1 月 1 日）
- city_code: その年の全国地方公共団体コード
- prefecture_code・prefecture・county・city_and_county・ward: boundary.municipalities と同じ（年による N03 の名称の持ち方の違いはそろえてある）
- geometry: 境界ポリゴン（EPSG:4612 / JGD2011）
- source_url・source_sha256: 行を作った zip ファイルの URL と SHA-256（boundary.source_file には載せない）

合併などでコードが変わった市区町村は、年ごとに別のコードの行になる。コードの対応は持たない（geocoder の code.city_history と /v1/codes/city を使う）。年ごとに全国を一括で簡略化しているので、年をまたぐ境界はずれる。

```sql
-- 2015 年と 2025 年で、市区町村の数を比べる
SELECT year, count(*) AS cities
FROM nlftp.boundary.municipalities_history
WHERE year IN (2015, 2025)
GROUP BY year;
```

## boundary.municipalities_wards_merged

市区町村境界（政令指定都市の区を市レベルに統合）。boundary.municipalities から政令指定都市の区を ST_Union_Agg で結合し、市単位の境界として出力する。区コードから市コードへのマッピングは、デジタル庁「アドレス・ベース・レジストリ（市区町村マスタデータ）」を加工して作成。東京23区（特別区）は独立した地方公共団体のため統合しない。

- city_code: 全国地方公共団体コード（5桁、政令指定都市は市レベルのコード）
- prefecture_code: 都道府県コード
- prefecture: 都道府県名
- county: 郡名
- city_and_county: 市区町村名
- geometry: 境界ポリゴン（EPSG:4612 / JGD2011）

## boundary.densely_inhabited_districts

人口集中地区（DID）の区域ポリゴン。A16（令和2年国勢調査）の人口集中地区データ。人口密度 4,000人/km² 以上の基本単位区が市区町村内で隣接し、人口 5,000人以上になる地域で、「市街地かどうか」を面で表す公式の区域。行政区域コードで境界・人口・統計データと結合できる。

- did_code: 人口集中地区コード（A16_001。7桁 = 行政区域コード5桁 + 人口集中地区符号2桁。この表で一意）
- city_code: 全国地方公共団体コード（A16_002。5桁。2020年時点）
- prefecture_code: 都道府県コード（行政区域コードの先頭2桁）
- prefecture: 都道府県名
- city_and_county: 市区町村名（A16_003。政令指定都市は区まで）
- did_number: 人口集中地区符号（A16_004。同じ市区町村に複数の地区がある場合に人口の多い順に振られる番号。1 か所だけなら 1）
- population: 人口（A16_005）
- area_km2: 面積（A16_006。km²）
- previous_population: 前回国勢調査（2015年）時点の人口（A16_007。前回は人口集中地区でなかった地区は NULL）
- previous_area_km2: 前回国勢調査（2015年）時点の面積（A16_008。km²。同上）
- population_share_pct: 市区町村人口に占める割合（A16_009。%）
- area_share_pct: 市区町村面積に占める割合（A16_010。%）
- census_year: 国勢調査年（A16_011）
- population_male / population_female: 人口（男）・人口（女）（A16_012 / A16_013）
- households: 世帯数（総数）（A16_014）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

1,463 地区を収録する。969 市区町村に分布し、地区の人口の合計は 88,285,927 人・面積の合計は 13,245.7 km²。

### 人口集中地区データの注意点

1 行 = 1 地区で、地区が飛び地に分かれる分は 1 行のマルチポリゴンにまとまっている。同じ市区町村に複数の地区が設定されることがあり（最多は豊田市と神戸市北区の 9 地区）、その場合は人口の多い順に符号が振られた別々の行になる。一意なのは did_code で、city_code は重複する。市区町村単位で見るときは city_code で集約する。

人口集中地区が設定されていない市区町村は行そのものが無い。地区があるのは 969 市区町村（政令指定都市は区単位）で、行政区域データ（令和7年版）の 1,898 に対しておよそ半分。

population_share_pct / area_share_pct は当該地区の人口・面積を市区町村の人口・面積で除した値なので、市区町村に複数の地区があるときは地区ごとの割合になる。市区町村の DID 人口比率を出すなら city_code で合計する。

previous_population / previous_area_km2 は前回国勢調査（2015年）時点の値で、前回は人口集中地区でなかった地区などは NULL（人口 82 地区・面積 73 地区。面積だけが欠測の地区も 1 件ある）。原典では欠測値が -99999 で入っているのを NULL に直している。

行政区域コードは2020年時点の5桁（チェックディジット無し）。その後の廃置分合は反映されていないため、boundary.municipalities（令和7年版）と結合すると 969 市区町村のうち 6（2024年に再編された浜松市の旧区）が一致しない。

## population.future_population_by_city

市区町村別の将来推計人口（2020〜2070年、5年ごと）。1kmメッシュ別将来推計人口を市区町村コード（SHICODE）で集計したもの。複数市区町村にまたがるメッシュの人口は該当市区町村へ均等按分して集計する。政令指定都市は区単位のコードで収録される。

- city_code: 市区町村コード（5桁。政令指定都市は区単位）
- prefecture_code: 都道府県コード（2桁）
- prefecture / county / city_and_county / ward: 都道府県名・郡名・市区町村名・行政区名（行政区名は政令指定都市のみ、他は NULL）
- population_2020 〜 population_2070: 推計年次別の総人口（人、2020〜2070年の5年ごと）
- growth_rate_2025_2035 / growth_rate_2025_2050: 人口増減率（%。2025年比）
- elderly_ratio_2025 / elderly_ratio_2050: 高齢化率（65歳以上人口の割合、%）

メッシュの SHICODE は令和2年国勢調査時点のコードのため、その後に再編された一部の自治体（浜松市の旧行政区など）や福島県浜通りの特別集計コード（07999）では名称が NULL になる。

推計値は総務省「令和2年国勢調査」と国立社会保障・人口問題研究所「日本の地域別将来推計人口（令和5年推計）」に基づく。

## population.future_population_by_mesh_1km

1kmメッシュ単位の将来推計人口。地図ヒートマップ用。

- mesh_code: メッシュコード（基準地域メッシュ、1km四方）
- city_code: 市区町村コード（複数市区町村にまたがるメッシュは "_" 連結）
- population_2025 / population_2035 / population_2050: 推計年次別の総人口（人）
- growth_rate_2025_2050: 人口増減率（%。2025年比）
- elderly_ratio_2025 / elderly_ratio_2050: 高齢化率（%）
- geometry: メッシュポリゴン（EPSG:6668 / JGD2011）

国土数値情報「1kmメッシュ別将来推計人口（R6国政局推計）」。推計値は総務省「令和2年国勢調査」と国立社会保障・人口問題研究所「日本の地域別将来推計人口（令和5年推計）」に基づく。

## population.future_population_by_mesh_500m

500mメッシュ単位の将来推計人口。1kmメッシュでは粗すぎる商圏分析や按分の用途向け。

- mesh_code: メッシュコード（2分の1地域メッシュ、500m四方の9桁）
- city_code: 市区町村コード（複数市区町村にまたがるメッシュは "_" 連結）
- population_2025 / population_2035 / population_2050: 推計年次別の総人口（人）
- growth_rate_2025_2050: 人口増減率（%。2025年比）
- elderly_ratio_2025 / elderly_ratio_2050: 高齢化率（%）
- geometry: メッシュポリゴン（EPSG:6668 / JGD2011）

466,792 行。mesh_code の先頭8桁が future_population_by_mesh_1km の mesh_code と一致するので、粒度をまたぐ結合はこの桁で行う。

メッシュコードは一意ではない。都府県境をまたぐメッシュは県ごとに行が分かれ、それぞれの県の分だけを持つ（1kmで895・500mで897メッシュ）。市区町村ごとの合計は粒度をまたいで一致しない。複数市区町村にまたがるメッシュの city_code が "_" 連結になり、どのメッシュがまたぐかが粒度で変わるため。市区町村単位の値は future_population_by_city を使う。

人口の少ないメッシュは原典で秘匿処理の対象になり、65歳以上人口が近隣のメッシュへ移される。総人口は秘匿処理前の値（PTN）を収録しているのに対し、高齢化率の分子となる65歳以上人口（PTC）は秘匿処理後の値なので、メッシュ単位の高齢化率は秘匿された側で低く、移された先で高く出る。elderly_ratio_2025 が 0 になる行（population_2025 は正）は1kmで5.0%・500mで9.6%、100 を超える行は1kmで0.5%・500mで1.2%ある。人口の多いメッシュでも起きるため（500mの100超えのうち335行は population_2025 が10以上、最大100.1）、人口での足切りでは取り除けない。高齢化率はメッシュ単位で読まず、対象範囲を総人口で重み付けして平均する（`sum(population_2025 * elderly_ratio_2025) / sum(population_2025)`）。合計すれば移された分が戻り、都道府県単位の高齢化率は1kmメッシュ版と小数第3位まで一致する。

国土数値情報「500mメッシュ別将来推計人口（R6国政局推計）」。推計値は総務省「令和2年国勢調査」と国立社会保障・人口問題研究所「日本の地域別将来推計人口（令和5年推計）」に基づく。

## population.future_population_by_mesh_250m

250mメッシュ単位の将来推計人口。駅前や商店街など、500mメッシュでも粗い範囲の人口を見る用途向け。

- mesh_code: メッシュコード（4分の1地域メッシュ、250m四方の10桁）
- city_code: 市区町村コード（5桁）
- population_2025 / population_2035 / population_2050: 推計年次別の総人口（人）
- growth_rate_2025_2050: 人口増減率（%。2025年比）
- elderly_ratio_2025 / elderly_ratio_2050: 高齢化率（%）
- geometry: メッシュポリゴン（EPSG:6668 / JGD2011）

1,163,495 行。mesh_code の先頭9桁が future_population_by_mesh_500m の、先頭8桁が future_population_by_mesh_1km の mesh_code と一致する。population_2025 の全国合計は1kmメッシュ版と同じ 123,262,450 人。

1kmメッシュ・500mメッシュと違い、city_code は "_" 連結にならず、どのメッシュにも市区町村が1つだけ入る。メッシュコードは一意ではなく、都府県境をまたぐ 865 メッシュは県ごとに行が分かれる。

高齢化率の読み方は500mメッシュと同じで、メッシュ単位では読まず総人口で重み付けして平均する。elderly_ratio_2025 が 0 になる行（population_2025 は正）は 13.8%、100 を超える行は 1.8% ある。

国土数値情報「250mメッシュ別将来推計人口（R6国政局推計）」。推計値は総務省「令和2年国勢調査」と国立社会保障・人口問題研究所「日本の地域別将来推計人口（令和5年推計）」に基づく。

## port.flows

出発港と到着港を結ぶ線と、その間の貨物の流通量・定期便の就航数・積載可能量。S10a（2016年度版。流通量は2015年の港湾調査年報の値）の港湾間流通量。1 行 = 出発港から到着港への 1 方向の組（往復は別の行。11,085 行）。2016年度版より新しい版は無い。

- flow_id: 流通量ID（配布ファイル内の行の通し番号 OGC_FID。2016年度版のファイルに対する番号）
- origin_prefecture / origin_port: 出発港の都道府県・港湾名（S10a_001 / S10a_002。国外の港は都道府県が NULL で、港湾名に国名が入る）
- origin_is_overseas: 出発港が国外か（出発港が国外の行は 1,763 行）
- destination_prefecture / destination_port: 到着港の都道府県・港湾名（S10a_003 / S10a_004）
- destination_is_overseas: 到着港が国外か（到着港が国外の行は 1,799 行）
- weekly_passenger_cargo_ship_services / weekly_ferry_services / weekly_cargo_ship_services / weekly_roro_ship_services: 貨客船・フェリー・貨物船・RORO 船の 1 週間あたりの定期便就航数（S10a_005〜008。就航数が 1 以上の行は 709 行で、それ以外は 0）
- passenger_capacity: 運搬可能旅客数（S10a_009。原典が欠測（-9999）とした 216 行は NULL）
- capacity_trucks / capacity_chassis / capacity_trailers / capacity_medium_vehicles / capacity_passenger_cars: 積載可能台数（S10a_010〜014）
- capacity_containers: 積載可能個数（S10a_015）
- capacity_other_tons: その他の積載可能量（S10a_016。トン）
- chemicals_transportable: 化成品を運べるか（S10a_017。○ が true、× が false。値があるのは 673 行で、就航数が 1 以上の 709 行のうち 38 行は NULL）
- tons_agriculture_fishery / tons_forestry / tons_minerals / tons_metal_machinery / tons_chemicals / tons_light_industry / tons_miscellaneous_industry / tons_special / tons_unclassified: 大分類ごとの流通量（S10a_018〜026。トン）
- geometry: 出発港と到着港を結ぶ直線（EPSG:6668 / JGD2011。実際の航路ではない）
- source_sha256: この行を読んだファイルの SHA-256（port.source_file の sha256 に当たる）

## port.flows_by_category

港湾間流通量を中分類の品種（81 種）ごとの行に展開したもの。1 行 = 1 つの港湾間 × 1 品種（流通量が 0 の品種は行にしていない。46,143 行）。同じ港湾間で品種を合計すると、port.flows の大分類の合計と一致する。

- flow_id: 流通量ID（port.flows の flow_id）
- category_code: 品種コード（中分類の 3 桁のコード。011 麦 〜 541 分類不能のもの）
- category_name: 品種名
- tons: 流通量（S10a_027〜107。トン）

## port.sea_routes

内航船舶の定期便の航路。S10a（2016年度版、2016年の時点）の海上経路。1 行 = 航路 1 本（496 行）。出発港・寄港地・到着港・船種・総トン数が同じ航路が 3 組ある（苅田から横須賀の 2 本は全列が同じで、博多と那覇の往復それぞれ 2 本は距離・積載可能量・就航数が違う別の便）。route_id で区別する。

- route_id: 航路ID（配布ファイル内の行の通し番号 OGC_FID。2016年度版のファイルに対する番号）
- origin_prefecture / origin_port: 出発港の都道府県・港湾名（S10a_108 / S10a_109）
- port_of_call_prefecture / port_of_call: 寄港地の都道府県・港湾名（S10a_110 / S10a_111。寄港地が無い 314 行は NULL）
- destination_prefecture / destination_port: 到着港の都道府県・港湾名（S10a_112 / S10a_113）
- ship_type: 船種（S10a_114。貨客船・フェリー・貨物船・RORO船）
- distance_km: 航行距離（S10a_115。原典が欠測（9999）とした 198 行は NULL）
- gross_tonnage: 総トン数（S10a_116）
- capacity_trucks / capacity_chassis / capacity_trailers / capacity_medium_vehicles / capacity_passenger_cars: 積載可能台数（S10a_117〜121）
- capacity_containers: 積載可能個数（S10a_122）
- capacity_other_tons: その他の積載可能量（S10a_123。トン）
- chemicals_transportable: 化成品を運べるか（S10a_124。○ が true、× が false）
- passenger_capacity: 運搬可能旅客数（S10a_125。原典が欠測（-9999）とした 145 行は NULL）
- weekly_services: 1 週間あたりの就航数（S10a_126。原典が欠測（-1）とした 2 行は NULL）
- geometry: 出発港・寄港地・到着港を結ぶ折れ線（EPSG:6668 / JGD2011。実際の航跡ではない）
- source_sha256: この行を読んだファイルの SHA-256（port.source_file の sha256 に当たる）

## port.source_file

国土数値情報ダウンロードサイトから取得した港湾間流通量・海上経路データの zip の一覧。1 行 = 1 ファイル。

## railway.lines

鉄道路線（路線名・運営会社・鉄道区分単位）のラインジオメトリ。N02（令和6年）の路線区間を路線単位に ST_Union_Agg で集約したもの。

- railway_class_code: 鉄道区分コード（N02_001。普通鉄道JR=11、普通鉄道=12、軌道=21 など）
- railway_class: 鉄道区分
- operator_type_code: 事業者種別コード（N02_002。JRの新幹線=1、JR在来線=2、公営鉄道=3、民営鉄道=4、第三セクター=5）
- operator_type: 事業者種別
- line_name: 路線名
- operator: 運営会社
- geometry: 路線ライン（EPSG:6668 / JGD2011）

## railway.stations

駅の代表点（ポイント）。N02（令和6年）の駅データ。駅は元データでは軌道区間のラインで表現されるため、その重心を代表点とした。同一駅が複数路線に属する場合は路線ごとに行が分かれる。

- railway_class_code: 鉄道区分コード（N02_001）
- railway_class: 鉄道区分
- operator_type_code: 事業者種別コード（N02_002）
- operator_type: 事業者種別
- line_name: 路線名
- operator: 運営会社
- station_name: 駅名
- station_code: 駅コード（N02_005c。駅を一意に識別する番号）
- station_group_code: 駅グループコード（N02_005g。乗換可能な同一駅グループを束ねるコード）
- geometry: 駅ポイント（EPSG:6668 / JGD2011。軌道区間ラインの重心）

## railway.passengers_by_station_annual

駅ごとの1日あたり乗降客数（2011〜2024年度）。S12（2024年度版）の駅別乗降客数データ。原典は 1 行に全年度を横持ちで持つが、1 行 = 駅 × 年度に正規化した。ジオメトリは railway.stations と同じく軌道区間ラインの重心を代表点とする。

- station_code: 駅コード（S12_001c。railway.stations テーブルの station_code と同じ体系）
- station_group_code: 駅グループコード（S12_001g。300m以内かつ同名の駅を束ねるコード）
- station_name: 駅名
- operator: 運営会社
- line_name: 路線名
- railway_class_code: 鉄道区分コード（S12_004）
- railway_class: 鉄道区分
- operator_type_code: 事業者種別コード（S12_005）
- operator_type: 事業者種別
- year: 年度（2011〜2024）
- passenger_count: 乗降客数（人/日。記載の無い年度は NULL）
- data_availability_code: データ有無コード（1=データ有、2=データなし、3=非公開、4=駅なし）
- data_availability: データ有無
- duplicate_code: 重複コード（1=当該路線駅に記載、2=他路線駅に記載、3=駅なし）
- duplicate_status: 重複区分
- note: 備考（原典資料の名称や注記）
- geometry: 駅ポイント（EPSG:6668 / JGD2011。軌道区間ラインの重心）

複数路線が乗り入れる駅は路線ごとに行が分かれ、乗降客数はそのうち 1 行にだけ記載される。駅としての合計は `station_group_code` で集約して出す。原典は記載の無い年度に 0 を入れているが、0 人ではなく「この行には記録が無い」の意味なので、当該路線駅に記載があり（重複コード 1）かつデータ有（データ有無コード 1）の年度以外は `passenger_count` を NULL にしている。理由は 2 つのコード列から読める。

北海道旅客鉄道・東日本旅客鉄道の無人駅は原典に情報が無く、九州旅客鉄道は乗降客数上位300駅以外が非公開のため、これらは値が入らない。廃止された駅も乗降客数側には残るので、`station_code` で railway.stations と結合すると数十行は結合先が無い。

国土数値情報 S12（2024年度版）を年度の縦持ちに正規化し、駅の代表点（ポイント）を持たせた。乗降客数は各鉄道事業者が独自に算出した値で、統一的な基準に基づくものではない。データが無い年度・非公開の年度・まだ駅が無かった年度は乗降客数が NULL になる。

## transit.bus_stops

バス停留所の位置（ポイント）。P11（第3.0版・令和4年度）のバス停留所データ。民間路線バス・公営路線バス・コミュニティバスが対象で、高速バス・デマンドバス・貸切バス・スクールバスは含まない。同一道路上にある同一事業者・同一名称の停留所は原典の時点で統合されている。

- prefecture_code: 都道府県コード（2桁）。配布ファイルの単位で、原典の属性ではなくファイル名に由来する
- stop_name: バス停名（P11_001）
- operator: 事業者名（P11_002。コミュニティバスは自治体名）
- bus_class_codes: バス区分コード（P11_004。当該停留所に停まる系統の区分コードを重複なく昇順で並べたもの。1=路線バス（民間）、2=路線バス（公営）、3=コミュニティバス、4=デマンドバス、5=その他）
- bus_classes: バス区分（複数ある場合は ／ 区切り）
- route_count: 系統数
- routes: バス系統（P11_003。系統番号・系統名をカンマ区切りで並べたもの）
- remarks: 備考（P11_005）
- geometry: バス停ポイント（EPSG:6668 / JGD2011）

原典は 1 つのバス停に紐づく系統を P11_003_01〜35 / P11_004_01〜35 の 35 組に分けて持ち、1 組の中でも系統をカンマ区切りで詰め込んでいる（24 件で次の組に送られる）。本データセットでは 35 組を順に連結して 1 つの系統リストに戻している。系統名と区分コードは同じ位置で対応する。

## transit.bus_routes

バス路線の経路（ライン）。N07（令和4年度）のバスルートデータ。民間路線バス・公営路線バス・コミュニティバスが対象。

- operator: 事業者名（N07_001。コミュニティバスは自治体名）
- geometry: 経路ライン（EPSG:6668 / JGD2011）

原典が経路を細かい区間に分けて持つため 1 行 = 1 区間になる。事業者ごとに 1 本の経路として見るには `ST_Union_Agg` で集約する。令和4年度版の属性は事業者名と備考のみで、備考は全件が空のため収録していない。旧版（平成23年度）にあった系統名・平日／土曜／日祝の運行頻度は令和4年度版には無く、便数の分析には使えない。

## facility.medical_institutions

医療機関の位置（ポイント）。P04（第3.0版・令和2年）の医療機関データ。全国の病院・診療所・歯科診療所の名称・所在地・診療科目・病床数・開設者分類を収録する。

- medical_class_code: 医療機関分類コード（P04_001。病院=1、診療所=2、歯科診療所=3）
- medical_class: 医療機関分類
- institution_name: 施設名称
- address: 所在地
- departments: 診療科目（全角空白区切り）
- establisher_type_code: 開設者分類コード（P04_007。国=1、公的医療機関=2、社会保険関係団体=3、医療法人=4、個人=5、その他=6、分類対象外=9。病院のみ分類対象）
- establisher_type: 開設者分類
- bed_count: 病床数（P04_008。当該施設が有する病床総数）
- emergency_hospital: 救急告示病院（P04_009。指定あり／指定なし）
- disaster_base_hospital: 災害拠点病院（P04_010。基幹災害拠点病院／地域災害拠点病院／指定なし）
- geometry: 医療機関ポイント（EPSG:6668 / JGD2011）

## facility.schools

学校の位置（ポイント）。P29（2023年度・令和5年度）の学校データ。全国の小学校・中学校・高等学校・大学・幼稚園・特別支援学校・認定こども園・専修学校等の名称・所在地・学校分類・管理者を収録する。行政区域コードで人口・統計データと結合できる。

- city_code: 行政区域コード（P29_001。都道府県コードと市区町村コードからなる）
- school_code: 学校コード（P29_002。全国の学校に設定された固有コード）
- school_class_code: 学校分類コード（P29_003。小学校=16001、中学校=16002、中等教育学校=16003、高等学校=16004、高等専門学校=16005、短期大学=16006、大学=16007、幼稚園=16011、特別支援学校=16012、認定こども園=16013、義務教育学校=16014、各種学校=16015、専修学校=16016）
- school_class: 学校分類
- school_name: 名称
- address: 所在地（P29_005。原典の表記を収録。都道府県名や市区町村名を含む場合がある）
- administrator_code: 管理者コード（P29_006。その他=0、国=1、都道府県=2、市区町村=3、民間=4）
- administrator: 管理者
- school_status_code: 休校区分コード（P29_007。調査なし=0、開校中=1、休校中=2）
- school_status: 休校区分
- geometry: 学校ポイント（EPSG:6668 / JGD2011）

## hazard.flood_inundation_areas

洪水浸水想定区域（河川単位・想定最大規模）のポリゴン。A31a（2025年度）のうち想定最大規模（L2）の浸水区域を収録する（計画規模は含まない。浸水継続時間は flood_duration_areas、家屋倒壊等氾濫想定区域は flood_collapse_areas）。河川ごとに浸水深ランク別のポリゴンを持つ。

- region_code: 地域コード（ダウンロード単位。都道府県コード 01〜47 または地方整備局等コード 81〜。8x 系は国管理河川）
- river_code: 河川番号（A31a_201。水系と河川を識別する10桁のコード）
- river_name: 河川名（A31a_202）
- admin_name: 河川管理者（A31a_204。国土交通大臣（地方整備局等）または都道府県知事）
- depth_rank: 浸水深ランク（A31a_205。1=0.5m未満、2=0.5m以上3m未満、3=3m以上5m未満、4=5m以上10m未満、5=10m以上20m未満、6=20m以上）
- depth_label: 浸水深の日本語ラベル
- xmin・ymin・xmax・ymax: ポリゴンの外接矩形の経度・緯度の範囲
- geometry: 浸水想定区域ポリゴン（EPSG:6668 / JGD2011）

近い位置の行が同じ行グループにまとめて書かれています。地点を含む区画を探すときは、範囲の列の条件を `ST_Contains` と一緒に指定すると、その地点の周りの行グループだけを読みます。

```sql
SELECT river_name, depth_label
FROM nlftp.hazard.flood_inundation_areas
WHERE xmin <= 140.47 AND xmax >= 140.47 AND ymin <= 36.37 AND ymax >= 36.37
  AND ST_Contains(geometry, ST_Point(140.47, 36.37))
```

2021年度以降版のライセンスは CC BY 4.0。

## hazard.flood_duration_areas

洪水浸水想定区域（河川単位）の浸水継続時間のポリゴン。A31a（2025年度）の浸水継続時間を収録する。浸水継続時間は、想定最大規模の降雨で浸水深が 0.5m に達してから 0.5m を下回るまでの時間。河川ごとに継続時間ランク別のポリゴンを持つ。

- region_code・river_code・river_name・admin_name: flood_inundation_areas と同じ
- duration_rank: 浸水継続時間ランク（A31a_305。1=12時間未満、2=12時間以上24時間未満、3=24時間以上72時間未満、4=72時間以上168時間未満、5=168時間以上336時間未満、6=336時間以上672時間未満、7=672時間以上）
- duration_label: 浸水継続時間の日本語ラベル
- xmin・ymin・xmax・ymax: ポリゴンの外接矩形の経度・緯度の範囲
- geometry: 浸水継続時間ポリゴン（EPSG:6668 / JGD2011）

河川ごとのポリゴンなので同じ場所が複数の河川で重なる。地点の継続時間を 1 つにするときは、重なった行の duration_rank の最大値を取る。使い方は flood_inundation_areas と同じで、範囲の列と `ST_Contains` を一緒に指定する。

## hazard.flood_collapse_areas

家屋倒壊等氾濫想定区域のポリゴン。A31a（2025年度）の氾濫流と河岸侵食を収録する。想定最大規模の降雨で家屋が倒壊・流失するおそれのある区域。

- region_code・river_code・river_name・admin_name: flood_inundation_areas と同じ
- hazard_class: 危険区域区分（A31a_405。1=氾濫流、2=河岸侵食）
- hazard_label: 危険区域区分の日本語ラベル
- xmin・ymin・xmax・ymax: ポリゴンの外接矩形の経度・緯度の範囲
- geometry: 家屋倒壊等氾濫想定区域ポリゴン（EPSG:6668 / JGD2011）

氾濫流は氾濫した水の流れの力、河岸侵食は川岸が削られることで家屋が倒壊するおそれのある区域。使い方は flood_inundation_areas と同じ。

## hazard.pluvial_flood_inundation_areas

雨水出水（内水）浸水想定区域のポリゴン。A51（2025年度版）の雨水出水（内水）浸水想定区域データ。水防法に基づいて市町村等が設定した、下水道や水路が雨水を捌ききれずに溢れる内水氾濫の浸水域を浸水深の区分ごとに収録する。

- prefecture_code: 都道府県コード（A51_002。2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 行政区域コード（A51_004。5桁。チェックディジット無し）
- city_and_county: 市区町村名（A51_003）
- data_year: 整備年度（原典資料が整備された年度。市区町村ごとに異なる）
- depth_label: 浸水深の区分（A51_005。「0.3m未満」「0.3m以上0.5m未満」などの表記）
- depth_min_m: 浸水深の下限（m。区分から読み取った値。下限の無い区分は NULL）
- depth_max_m: 浸水深の上限（m。区分から読み取った値。上限の無い区分は NULL）
- geometry: 浸水想定区域ポリゴン（EPSG:6668 / JGD2011）

河川の氾濫による flood_inundation_areas とは原因が違う。都市部では内水氾濫のほうが被害の主因になることがあり、洪水浸水想定区域だけを見ると浸水しないと読めてしまう場所が埋まる。両方を重ねて読む。

収録範囲は、水防法に基づく指定を受けた区域と、指定前でも想定最大規模降雨の内水浸水想定区域図を作成・公表している範囲に限られる。2025年度版で 22 都道府県・28 市区町村。区域の無い市区町村は値が NULL の行ではなく行そのものが存在せず、それは「浸水しない」ではなく「まだ想定図が作られていない」場合を含む。全国を網羅したデータではない。

浸水深の区分は「水害ハザードマップ作成の手引き」の区分（詳細版）を基にしているため、市区町村が公開している内水浸水想定区域図の区分と異なることがある。市区町村をまたいで比べるときは depth_label ではなく depth_min_m / depth_max_m を使う。

区域の外が「浸水しない」ことを意味するわけではなく、実際の内水氾濫がこの想定より広くなる場合もある。避難の判断には自治体の最新の情報を使う。

収録範囲: 区域を設定するのは市町村等なので、収録の単位も市区町村になる。

## hazard.multi_stage_flood_inundation_areas

降雨規模ごとの浸水想定のポリゴン。A53（2025年度版）の多段階浸水想定データ。河川管理者が作成した多段階の浸水想定図を、降雨規模ごとに浸水深の区分で収録する。

- bureau_code: 地方整備局等コード（配布単位の2桁。81 北海道開発局 〜 89 九州地方整備局）
- bureau_name: 地方整備局等名（地方整備局等コードから引いた名称）
- river_system_code: 水系コード（A53_001。6桁。対象区間で一意にならない）
- river_system_name: 水系名（A53_002。対象区間が分かれている水系はかっこ書きで区間が入る）
- data_year: 整備年度（原典資料が整備された年度。対象区間ごとに異なる）
- rainfall_probability_denominator: 降雨規模（A53_005。年超過確率の分母。10・30・50・100 と計画規模 150 または 200）
- depth_rank_3: 浸水深ランク3段階（A53_003。1〜3）
- depth_rank_3_label: 浸水深ランク3段階の区分（コードから引いた表記）
- depth_rank_6: 浸水深ランク6段階（A53_004。1〜6）
- depth_rank_6_label: 浸水深ランク6段階の区分（コードから引いた表記）
- depth_min_m: 浸水深の下限（m。6段階の区分から読み取った値）
- depth_max_m: 浸水深の上限（m。6段階の区分から読み取った値。上限の無い「20m以上」は NULL）
- geometry: 浸水想定区域ポリゴン（EPSG:6668 / JGD2011）

想定最大規模の降雨だけを対象にする flood_inundation_areas とは対象の降雨規模が違う。1 行 = 対象区間 × 降雨規模 × 浸水深の区分（385万0088行）で、同じ場所が降雨規模の数だけ重なって入るため、浸水面積や件数を出すときは降雨規模を 1 つに絞る。

収録される降雨規模は対象区間ごとに違う。計画規模は区間によって 1/150 か 1/200 のどちらか一方で、両方を持つ区間は無い。2025年度版では 105 の対象区間のうち計画規模が入るのは 37 区間（1/150 が 32・1/200 が 5）、1/10 が入るのは 74 区間。降雨規模をまたいで比べるときは、両方の規模を持つ区間に絞る。

収録範囲は河川管理者（地方整備局等）が作成した多段階浸水想定図のうち提供元が提供を受けたものに限られる。2025年度版で 105 の対象区間（水系コードでは 89）。区域の無い場所は行そのものが存在せず、それは「浸水しない」ではなく「まだ想定図が作られていない」場合を含む。全国の河川を網羅したデータではない。

水系コードは対象区間で一意にならない。淀川水系のように 1 つの水系が（桂川）（木津川上流）（木津川下流）（猪名川）へ分かれることがあり、区間名は水系名のかっこ書きに入る（89 の水系コードのうち 11 が複数の区間に分かれる）。区間を数えるときは水系名まで含めて集約する。

浸水深は3段階と6段階の2系統のランクで入る。6段階は3段階の 3m 以上を 3m以上5m未満・5m以上10m未満・10m以上20m未満・20m以上へ分けたもので、0.5m と 3m の区切りは両者で同じ。6段階の区切りは flood_inundation_areas の浸水深ランクと同じで、ラベルの表記も揃えてある。

整備年度は対象区間ごとに違う。石狩川（下流）水系のように、後の年度で降雨規模が追加されて 1 つの区間に複数の整備年度が並ぶことがある。

区域の外が「浸水しない」ことを意味するわけではなく、実際の浸水がこの想定より広くなる場合もある。避難の判断には自治体の最新の情報を使う。

絞らずに合計すると数え上げが数倍になる。

1/10 は 178,264 行、1/30 は 426,498 行、1/50 は 954,309 行、1/100 は 1,485,292 行、1/150 は 786,693 行、1/200 は 19,032 行。

細かく見るなら 6 段階を使う。

整備年度（data_year）は対象区間ごとに違う（2023年度 229万2463行・2024年度97万0027行・2025年度 58万7598行）。

## hazard.tsunami_inundation_areas

津波浸水想定区域のポリゴン。A40（2024年度版と過年度版）の津波浸水想定データ。津波防災地域づくり法に基づいて都道府県が設定した、最大クラスの津波が悪条件下で発生した場合の浸水域を浸水深の区分ごとに収録する。

- prefecture_code: 都道府県コード（A40_002。2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- data_year: 整備年度（原典資料が整備された年度。同じ都道府県が複数の年度に分かれることがある）
- depth_label: 浸水深の区分（A40_003。各都道府県の報告書等に記載されたランク区分の表記そのまま）
- depth_min_m: 浸水深の下限（m。区分から読み取った値。下限の無い区分は NULL）
- depth_max_m: 浸水深の上限（m。区分から読み取った値。上限の無い区分は NULL）
- geometry: 浸水想定区域ポリゴン（EPSG:6668 / JGD2011）

商用利用と再配信の条件を確認した36都道府県を収録する。京都・長崎、宮崎の2016・2020年度は事前連絡が条件に付く。愛媛の配布ファイルは2016年度のみで当該年度版は非商用利用に限られる。香川はファイルが配布されていない。

浸水深の区分は都道府県ごとに区切りの値も表記も違う（「0.3m未満」「0.01m以上 〜 0.3m未満」「5m以上」など）。都道府県をまたいで比べるときは depth_label ではなく depth_min_m / depth_max_m を使う。

同じ都道府県が複数の整備年度に分かれるのは、年度で対象の海域が違うことがあるため（兵庫県は瀬戸内側が2016年度・日本海側が2018年度）。範囲が新しい年度に収まる旧年度は同じ範囲の作り直しとみなして除いているので、data_year で絞らずそのまま使ってよい。

区域の外が「浸水しない」ことを意味するわけではなく、実際の津波がこの想定より大きくなる場合もある。避難の判断には自治体の最新の情報を使う。

## hazard.landslide_hazard_areas

土砂災害警戒区域・土砂災害特別警戒区域のポリゴン。A33（2025年度版）の土砂災害警戒区域データ。土砂災害防止法第7条に基づいて都道府県が指定した区域を、現象の種類ごとに収録する。京都府を除く46都道府県を収録する（京都府は商用利用不可のため）。

- prefecture_code: 都道府県コード（A33_003。区域を指定した都道府県の2桁コード）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- phenomenon_code: 現象種別コード（A33_001。1=急傾斜地の崩壊、2=土石流、3=地滑り）
- phenomenon: 現象の種類
- zone_code: 区域コード（A33_002。1=警戒区域（指定済）、2=特別警戒区域（指定済）、3=警戒区域（指定前）、4=特別警戒区域（指定前））
- zone_type: 区域の種別（区域コードから読み取った土砂災害警戒区域／土砂災害特別警戒区域）
- is_designated: 指定済みか（区域コードから読み取った指定の状態。false は基礎調査結果の公表段階）
- zone_number: 区域番号（A33_004。都道府県が区域に付けた番号）
- zone_name: 区域名（A33_005）
- address: 所在地（A33_006。同一の区域名が複数市町村にある場合は「※」で市町村名を示す）
- notice_date: 告示日（A33_007。区域を公示した年月日）
- special_zone_unspecified: 特別警戒区域未指定（A33_008。警戒区域のみ公示し特別警戒区域の調査・公示を行っていない区域が true）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

収録範囲は「オープンデータとしての利用可（商用利用可・再配信可）」とされた都道府県に限られる。公開条件の確認が前提になる「条件付公開」の県は収録しない。収録している都道府県でも県内のすべての区域を網羅しているわけではない。

1 行 = 1 ポリゴンで、1 つの区域が複数のポリゴンに分かれることがある。区域番号は都道府県・現象の種類ごとの通し番号で都道府県内では一意にならないため、区域を数えるときは prefecture_code・phenomenon_code・zone_code・zone_number・zone_name で集約する。

警戒区域（zone_code 1・3）と特別警戒区域（zone_code 2・4）は同じ場所に重なって収録される。面積を合計するときは zone_type で絞る。

位置は縮尺1/25,000〜1/50,000相当の概略で、法定図書ではない。宅地建物取引業法に基づく重要事項説明等の根拠には使えない。区域の外が「土砂災害が起きない」ことを意味するわけでもないので、厳密な範囲は指定した都道府県の所管課が持つ資料で確認する。

国土数値情報 A33（2025年度版、データ基準日 2025年8月1日）が元データ。

## hazard.steep_slope_hazard_zones

急傾斜地崩壊危険区域のポリゴン。A47（2021年度）の急傾斜地崩壊危険区域データ。急傾斜地法第3条に基づいて都道府県知事が指定した区域で、区域内では切土・盛土・立木の伐採などが知事の許可を要する。

- prefecture_code: 都道府県コード（A47_001。区域を指定した都道府県の2桁コード）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 市町村コード（A47_002。5桁。複数の市区町村にまたがる区域は代表の1つ。未記載の区域（738行）は NULL）
- city_and_county: 市町村名（A47_003。複数の市区町村にまたがる区域は半角カンマ区切り。未記載の区域は NULL）
- zone_name: 区域名（A47_004。一部の都道府県では提供元の注記「*R3確認済(不明)」が名称に入る）
- address: 所在地（A47_005。「住所」「市町村名」等が公示された所在地）
- notice_date: 公示年月日（A47_006。不明な区域は NULL）
- notice_number: 公示番号（A47_007。書式は都道府県ごとに違う。未記載の区域は NULL）
- designated_area_ha: 指定面積（ha）（A47_008。未記載の区域は NULL）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

土砂災害警戒区域（landslide_hazard_areas）とは根拠法が違う。土砂災害警戒区域は土砂災害防止法に基づく警戒避難体制のための区域で、急傾斜地崩壊危険区域は行為の制限を伴う区域。同じ斜面が両方に入ることも、片方だけに入ることもある。

35都道府県の26,674ポリゴンを収録する。オープンデータ公開の23道県に、再利用条件を確認した秋田・山形・千葉・東京・神奈川・富山・石川・三重・大阪・兵庫・愛媛・長崎を加えた。広島の配布は点のみ。宮城は利用目的の条件があり、汎用の再配布の根拠を確認できていない。区域の詳細は所管部署の告示図書を確認する。兵庫県ではポリゴンの外でも確認が必要。東京都の原典は2020年6月5日時点。

1 行 = 1 ポリゴンで、1 つの区域が複数のポリゴンに分かれることがある。区域名は都道府県内で一意にならないため、区域を数えるときは prefecture_code・city_code・zone_name・notice_date・notice_number で集約する（岩手県を除く 26,397 ポリゴンに対して 24,758 区域）。岩手県の 277 行はこのキーが全行同じ値になるので、区域としては分けられない。

指定面積は区域全体の値で、区域が複数のポリゴンに分かれているとその値が各行に繰り返し入る。行のまま合計すると分かれている区域を二重に数えるので、上と同じキーで集約してから合計する。指定面積を記載していない都道府県もあるため、合計しても収録範囲の面積にはならない。和歌山県には指定面積がポリゴンの面積の1万倍前後になる行が数十件あり、面積の大きい側の外れ値は原典の誤りとして扱う。

公示年月日は1,050行が未記載。岩手県の277行は所在地・公示年月日・公示番号が未記載で、区域名も全行が提供元の注記「*R3確認済(不明)」だけになっている。

位置は縮尺1/25,000相当の概略で（提供元が測った位置のずれの最大値は実寸25m）、法定図書ではない。宅地建物取引業法に基づく重要事項説明等の根拠には使えない。区域の外が「斜面の崩壊が起きない」ことを意味するわけでもないので、厳密な範囲は指定した都道府県の所管課が持つ資料で確認する。

全国を網羅したデータではないので、県をまたいだ比較や件数の合計を出すときは収録されている都道府県を先に確認する。

## hazard.landslide_prevention_zones

地すべり防止区域のポリゴン。A46（2021年度）の地すべり防止区域データ。地すべり等防止法第3条に基づいて主務大臣が指定した区域で、区域内では地下水を増やす行為・のり切・切土・ため池や用排水路の新築などが都道府県知事の許可を要する。

- prefecture_code: 都道府県コード（A46_001。区域を指定した都道府県の2桁コード）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 行政コード（A46_002。5桁。未記載の区域179行は NULL）
- city_and_county: 市町村名（A46_003。現在の所在地となる市町村名。未記載の区域は NULL）
- zone_name: 区域名（A46_004。名称が提供元の注記だけになっている行がある（「※」「*R3確認済(不明)」など））
- address: 所在地（A46_005。「住所」「市町村名」等が告示された所在地。未記載の区域179行は NULL）
- notice_date: 告示年月日（A46_006。不明な区域350行は NULL）
- notice_number: 告示番号（A46_007。書式は都道府県ごとに違う。未記載の区域606行は NULL）
- designated_area_ha: 指定面積（ha）（A46_008。未記載の区域1,486行は NULL）
- competent_agency: 所管省庁（A46_009 から引いた名称。国土交通省 / 農林水産省農村振興局 / 林野庁）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

所管省庁が3つに分かれる。宅地や河川の地すべりは国土交通省、農地の地すべりは農林水産省農村振興局、森林の地すべりは林野庁が所管し、同じ都道府県の中に3者の区域が並ぶ（国土交通省3,871・農林水産省農村振興局1,278・林野庁1,776ポリゴン）。

急傾斜地崩壊危険区域（steep_slope_hazard_zones）・砂防指定地（sabo_designated_areas）とは根拠法が違う。地すべり防止区域は地すべり等防止法、急傾斜地崩壊危険区域は急傾斜地法、砂防指定地は砂防法で、3つ合わせて砂防三法と呼ばれる。同じ斜面が複数の区域に入ることも、1つだけに入ることもある。

収録範囲は46都道府県の101組。うち22組の追加条件は、概略位置・精度・情報の時点・収録範囲の注意と、厳密な区域の確認方法に関するもの。宮城県の国土交通省・林野庁所管分、長野県の農林水産省農村振興局・林野庁所管分は追加確認が必要なため収録対象外。[都道府県別の利用条件表](https://nlftp.mlit.go.jp/ksj/gml/codelist/R6_Terms_of_Use_Landslide.xlsx)

北海道・京都府の林野庁所管分は概略図として扱う。埼玉県の林野庁所管分は約5万分の1の図面に基づくため精密作業には使えない。東京都の国土交通省所管分は2017年5月19日時点。兵庫県の国土交通省所管分の指定区域を調べるときは、表示の区域外でも県の所管土木事務所で確認する。福岡県・宮崎県の農林水産省農村振興局所管分はそれぞれ27区域のうち23区域、6区域のうち5区域を収録する。

1 行 = 1 ポリゴンで、1 つの区域が複数のポリゴンに分かれることがある。区域名は都道府県内で一意にならないため、区域を数えるときは prefecture_code・competent_agency・city_code・zone_name・notice_date・notice_number で集約する（6,925ポリゴンに対して6,801区域）。

指定面積は区域全体の値で、区域が複数のポリゴンに分かれているとその値が各行に繰り返し入る。行のまま合計すると分かれている区域を二重に数えるので、上と同じキーで集約してから合計する。長野・静岡は全行で指定面積が未記載。合計で示せるのは値がある区域の面積に限られる。

区域名が提供元の注記だけになっている行があり、「※」が85行、「*R3確認済(不明)」が17行ある。実名の頭に「※」が付く行も8行ある。

位置は縮尺1/25,000相当の概略で（提供元が測った位置のずれの最大値は実寸25m）、法定図書ではない。宅地建物取引業法に基づく重要事項説明等の根拠には使えない。区域の外が「地すべりが起きない」ことを意味するわけでもないので、厳密な範囲は指定した区域の管理者（各都道府県）が持つ資料で確認する。

条件付き公開の26組（成果物への特記事項の明記など県ごとの条件の承諾が前提）は含まない。全国を網羅したデータではないので、県をまたいだ比較や件数の合計を出すときは収録されている組み合わせを先に確認する。

告示年月日は323行、告示番号は409行が未記載。

## hazard.sabo_designated_areas

砂防指定地のポリゴン。A52（2023年度）の砂防指定地データ。砂防法第2条に基づいて国土交通大臣が指定した土地で、指定地内では土石・砂礫の採取、工作物の設置、樹木の伐採などが都道府県の条例で制限される。

- prefecture_code: 都道府県コード（A52_001。2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 市町村コード（A52_002。5桁）
- city_and_county: 市町村名（A52_003。複数ある場合は半角カンマ区切りで行政コードの昇順（137行））
- river_name: 河川渓流名（A52_004。未記載（775行）は NULL）
- tributary_name: 支渓名（A52_005。未記載（33,259行）は NULL）
- notice_date: 告示年月日（A52_006 を和暦の年月日として読んだ日付。読めなかった行（4,618行）は NULL）
- notice_date_text: 告示年月日（原文）（A52_006。提供元の表記そのまま。空白（1,114行）は NULL）
- notice_number: 告示番号（A52_007。書式は都道府県ごとに違う。未記載（1,792行）は NULL）
- designated_area_ha: 指定面積（ha）（A52_008。未記載（28,971行）は NULL）
- reference_number: 整理番号（A52_009。都道府県で使用しているユニーク番号。未記載（11,733行）は NULL）
- designation_method: 指定方法（A52_010。「字・地番指定」「線指定」「標柱指定」等。未記載（39,385行）は NULL）
- data_as_of: データ時点（提供元が都道府県別に公開している時点の表記）
- geometry: 指定地ポリゴン（EPSG:6668 / JGD2011）

収録範囲は提供元が原典資料の提供を受けた24都道府県（青森・岩手・茨城・栃木・埼玉・千葉・東京・神奈川・新潟・石川・長野・岐阜・静岡・滋賀・和歌山・島根・広島・徳島・香川・高知・長崎・熊本・鹿児島・沖縄）に限られる。残りの23道府県は行そのものが無く、それは「砂防指定地が無い」ではなく「提供元が資料の提供を受けていない」。収録された都道府県の中でもその県のすべての砂防指定地を網羅しているわけではない。データの時点は都道府県ごとに違い（平成30年3月末〜令和5年6月末）、data_as_of に提供元の表記が入る（新潟県・静岡県の2県は原典が日付なので ISO 形式の日付になる）。

1 行 = 1 ポリゴンで、1 つの指定地が複数のポリゴンに分かれることがある。整理番号は都道府県が使う通し番号で、同じ都道府県・同じ整理番号の行が複数あるものが 2,632 組ある。1 つの指定地が分かれたものと、番号の使い回しが混ざっていて、209 組は行ごとに指定面積が違う。指定地を数えるときは prefecture_code と reference_number で集約するが、整理番号が未記載の 11,733 行はこの方法では分けられない。

指定面積が入っているのは 17,337 行（37%）だけで、13都県（茨城・埼玉・千葉・東京・石川・長野・岐阜・静岡・滋賀・徳島・香川・長崎・鹿児島）は全行で未記載。複数のポリゴンに分かれた指定地では同じ値が各行に繰り返し入るので、行のまま合計しない。

告示年月日は提供元の表記がそろっていない。「昭和42年3月30日」のような和暦の年月日として読める 41,690 行（90%）だけを notice_date に日付として入れ、年だけのもの・番号らしき数字・複数の告示を並べたものは NULL にする。元の表記は notice_date_text に残してあるので、日付にならなかった行はそちらで読む。

位置は縮尺1/25,000〜1/50,000相当の概略で、法定図書ではない。宅地建物取引業法に基づく重要事項説明等の根拠や、申請資料・根拠を示す必要がある資料には使えない。厳密な位置は、本データの範囲外であっても砂防指定地を指定した管理者（各都道府県の所管課や土木事務所等）が持つ資料で確認する。

急傾斜地崩壊危険区域（steep_slope_hazard_zones）・地すべり防止区域（landslide_prevention_zones）とは根拠法が違う。砂防指定地は砂防法、急傾斜地崩壊危険区域は急傾斜地法、地すべり防止区域は地すべり等防止法で、3つ合わせて砂防三法と呼ばれる。同じ渓流が複数の区域に入ることもある。

県をまたいだ比較や件数の合計を出すときは収録されている都道府県を先に確認する。

## hazard.disaster_risk_areas

災害危険区域のポリゴン。A48（2021年度）の災害危険区域データ。建築基準法第39条に基づいて地方公共団体が条例で指定した区域で、区域内では住居の用に供する建築物の建築が条例の定めるところにより制限される。

- prefecture_code: 都道府県コード（区域が属する都道府県。2桁。指定した団体の都道府県ではなく配布の単位）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 市町村コード（A48_003。区域が存在する市区町村の5桁の代表行政コード）
- city_and_county: 市町村名（A48_002）
- designating_body: 指定主体（A48_004。都道府県 / 市町村。原典の値で、市が指定した区域に都道府県が入っていることがある（愛媛県の283行））
- zone_name: 区域名（A48_005。未記載（3,240行）は NULL）
- address: 所在地（A48_006。未記載（1,362行）は NULL。原典の桁数の上限で切られている行が234あり、末尾が半角スペースとアスタリスクで終わる）
- reason: 指定理由（A48_007。水害（河川）/ 水害（海）/ 水害（河川・海）/ 急傾斜地崩壊等 / 地すべり等 / 火山被害 / その他）
- reason_detail: 指定理由詳細（A48_008。原典の表記。「津波・高潮」「急傾斜地崩壊」など団体ごとに書き方が違う）
- notice_date: 告示年月日（A48_009。不明（1,243行）は NULL）
- notice_number: 告示番号（A48_010。書式は団体ごとに違う。未記載は NULL）
- ordinance_name: 根拠条例（A48_011）
- designated_area_ha: 指定面積（ha）（A48_012。未記載（11,823行）は NULL）
- reference_scale: 縮尺（A48_013。記載があるのは 3,045 行。未記載は NULL）
- remarks: その他（A48_014。区域の区分や災害危険基準高等。記載があるのは 1,096 行。未記載は NULL）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

指定するのは都道府県と市町村の両方で（指定主体が都道府県 14,713 行・市町村 6,364 行）、砂防三法に基づく区域（steep_slope_hazard_zones・landslide_prevention_zones・sabo_designated_areas）のようにすべて都道府県知事が指定する区域とは指定の主体が違う。規制の内容も違い、砂防三法の区域が切土・盛土などの行為を許可制にするのに対して、災害危険区域は住居用の建築物そのものを制限する。同じ斜面が両方に入ることも、片方だけに入ることもある。

指定の理由は急傾斜地の崩壊だけではない。急傾斜地崩壊等 15,084 行・水害（海）3,539 行・水害（河川）481 行・水害（河川・海）126 行・地すべり等 63 行・火山被害 6 行・その他 6 行で、津波や高潮で住居の建築を制限している区域も含む。

収録範囲は「オープンデータにて公開」とされた団体と、再利用条件を確認した3団体が指定した区域（36都道府県・586市区町村・21,077ポリゴン）。収録されるのは北海道・青森・岩手・宮城・秋田・福島・茨城・栃木・群馬・千葉・東京・神奈川・新潟・富山・石川・福井・長野・岐阜・静岡・愛知・滋賀・京都・大阪・兵庫・和歌山・鳥取・島根・広島・徳島・愛媛・佐賀・長崎・熊本・宮崎・鹿児島・沖縄。条件付き公開からは静岡県（CC BY 4.0、出典と配布ページのリンクを表示）、北海道中頓別町（暫定形状。詳細は町へ確認）、大阪府和泉市（位置に誤差がある場合あり）を収録する。一覧で「未作成」とされた41団体と、区域の属性はあっても形状のデータが配布されていない山形県は提供元から配布されていない。「未作成」は GIS データが作られていないという意味で、区域が無いという意味ではない（41団体のうち28団体には指定理由が書かれている）。区域が無い場所は「災害危険区域ではない」ではなく「収録していない」場合を含む。

1 行 = 1 ポリゴンで、1 つの区域が複数のポリゴンに分かれることがある。区域名は都道府県内で一意にならず、空の行も 3,240 ある。区域を数えるときは prefecture_code・city_code・zone_name・notice_date・notice_number で集約する（19,305 ポリゴンに対して 13,271 区域）。

指定面積は区域全体の値で、区域が複数のポリゴンに分かれているとその値が各行に繰り返し入るので行のまま合計しない。11,823 行（53%）は未記載で、秋田・栃木・東京・石川・長野・滋賀・鳥取・広島・宮崎は全行が未記載。

指定主体（designating_body）は原典の値で、市が指定した区域に都道府県が入っていることがある。愛媛県は全行が都道府県だが、うち283行は根拠条例が松山市・今治市・新居浜市・西条市の条例で、実際に指定したのは市。どちらが指定したかを厳密に見るときは ordinance_name を併せて読む。

所在地は原典の桁数の上限（254バイト）で切られている行が234あり、末尾が半角スペースとアスタリスクで終わる。全文は提供元が配布 zip に同梱している「254バイト超過リスト」にあり、このテーブルには取り込んでいない。

位置は縮尺1/25,000相当の概略で、法定図書ではない。宅地建物取引業法に基づく重要事項説明等の根拠には使えない。区域の外が「災害が起きない」ことを意味するわけでもなく、厳密な範囲は指定した地方公共団体の所管課が持つ区域図で確認する。

全国を網羅したデータではないので、地域をまたいだ比較や面積の合計を出すときは収録されている団体を先に確認する。

行のまま合計すると分かれている区域を二重に数えるので、上と同じキーで集約してから合計する。

## hazard.low_lying_areas

低位地帯のポリゴン。G08（2015年度）の低位地帯データ。周辺よりも標高が低く凹んでいる土地で、多くは自然排水が困難で内水氾濫が想定される。標高メッシュから凹地を埋める演算（Fill）で抽出した 1ha 以上の凹地を収録する（47都道府県・123,745ポリゴン）。

- prefecture_code: 都道府県コード（配布ファイルの都道府県。2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- area_ha: 面積（ha）（G08_001。低位地帯全体の面積。複数のポリゴンに分かれると各行に同じ値が入る）
- max_inundation_depth_m: 最大浸水深（m）（G08_002。凹地を縁まで満たしたときの最深部の深さ）
- reference_data_code: 参照資料コード（G08_003。1=10mDEM、2=5m空中写真DEM、3=5mレーザDEM、4=2mDEM、5=混在（10m含む）、6=混在（10m含まない））
- reference_data: 参照資料（参照資料コードの名称）
- geometry: 低位地帯ポリゴン（EPSG:6668 / JGD2011）

海面より低い土地（いわゆるゼロメートル地帯）のデータではない。標高が海面より高くても、周りより低ければ低位地帯になる。湖沼も凹地として抽出されていて、琵琶湖は 67,190.75ha の1ポリゴンとして入っている。

浸水想定区域（flood_inundation_areas・pluvial_flood_inundation_areas・multi_stage_flood_inundation_areas など）は河川や降雨の規模を置いて計算した想定で、低位地帯は地形だけから決まる。想定の出ていない場所で、地形的に水が溜まりやすい所を拾うのに使える。

最大浸水深は降雨の想定に基づく値ではない。中央値は 1.2m だが、カルデラや山間の盆地も凹地として抽出されるため、100m 以上が 167 行（27都道府県）あり、最大は 970.4m。浸水の深さとして読むのは平野部の小さな凹地に限る。

面積は低位地帯全体の値で、1 つの低位地帯が複数のポリゴンに分かれると同じ値が各行に繰り返し入る（愛知県では 9,250.79ha の同じ値が5行にある）。行のまま合計しない。面積属性がポリゴンから計算した面積の 1.1 倍を超える行が 4,555、0.9 倍を下回る行が 24 あり、後者には霞ヶ浦のように 1万ha を超えるポリゴンの面積属性が 2.4ha になっている行を含む。県や市区町村で面積を集計するときは geometry から計算する。

原典のポリゴンのうち 6,182 は自己交差などで不正な形状だったので、ST_MakeValid で修復している。抽出に使った標高データは地域ごとに違い、5mレーザDEM が 94,851 行（77%）で最も多く、10mDEM だけから抽出した行が 5,953 ある。

この地図の作成にあたっては、国土地理院長の承認を得て、同院発行の基盤地図情報（数値標高モデル）を使用している（承認番号 平27情使、第585号）。

## hazard.large_fill_areas

大規模盛土造成地のポリゴン。A54（2023年）の大規模盛土造成地データ。谷や沢を埋めた谷埋め型と、傾斜地盤上に盛土した腹付け型の大規模な造成地の概ねの範囲を、市町村が造成前後の地形図を重ねて抽出したもの（47都道府県・998市区町村・52,530ポリゴン）。

- prefecture_code: 都道府県コード（A54_002。2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 市区町村コード（A54_004。5桁。政令指定都市は区ではなく市のコード）
- city_and_county: 市区町村名（A54_005）
- fill_type_code: 盛土区分コード（A54_001。1=谷埋め型、2=腹付け型、9=区分をしていない）
- fill_type: 盛土区分（盛土区分コードの名称）
- fill_number: 盛土番号（A54_006。市区町村が付けた番号。番号を持たない行は NULL）
- geometry: 大規模盛土造成地ポリゴン（EPSG:6668 / JGD2011）

安全性の確認が必要な盛土造成地を示したもので、直ちに危険性のある盛土造成地を示すものではない。調査に使ったデータの作成時期や精度によって、すべての盛土造成地を抽出できているわけでもない。宅地建物取引業法に基づく重要事項説明等の根拠には使えない。

盛土区分は谷埋め型が 47,328 行（90%）、腹付け型が 4,299 行、区分をしていないものが 903 行。

1 つの盛土造成地が複数のポリゴンに分かれて、同じ盛土番号が複数の行に入ることがある（同じ市区町村で盛土番号が重なるのは 380 番号・958 行）。行の数は盛土造成地の数ではない。盛土番号の書式は市区町村ごとにばらばらで、豊田市（331 行）は番号を持たない。

市区町村コードは政令指定都市でも区ではなく市のコードが入る（横浜市は 14100 の 3,274 行）。東京都の特別区は区のコードが入る。原典のポリゴンのうち 404 は自己交差などで不正な形状だったので、ST_MakeValid で修復している。

これまでの大規模地震で滑動崩落の被害が出た盛土造成地の実態を踏まえて整備されている。

最新の情報は各自治体に確認する。

## hazard.storm_surge_inundation_areas

高潮浸水想定区域のポリゴン。A49（2024年度版）の高潮浸水想定区域データ。水防法に基づいて都道府県が設定した、想定し得る最大規模の高潮による浸水域を浸水深の区分ごとに収録する。

- prefecture_code: 都道府県コード（A49_002。2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- data_year: 整備年度（原典資料が整備された年度。都道府県ごとに異なる）
- depth_label: 浸水深の区分（A49_003。「0.3m未満」「0.3m以上0.5m未満」などの表記）
- depth_min_m: 浸水深の下限（m。区分から読み取った値。下限の無い区分は NULL）
- depth_max_m: 浸水深の上限（m。区分から読み取った値。上限の無い区分は NULL）
- geometry: 浸水想定区域ポリゴン（EPSG:6668 / JGD2011）

オープンデータの14都府県と、千葉県の東京湾沿岸（2020年度）を収録する。行が無い地域には、区域が設定されていない場所と収録対象外の場所がある。

浸水深の区分は「水害ハザードマップ作成の手引き」の区分（詳細版）を基にしているため、都道府県が公開している高潮浸水想定区域図の区分と異なることがある。

同じ都道府県が複数の整備年度で提供されるが、2023年度以降のデータは提供元が過年度整備分を最新年度に統合している。統合済みの年度がある都道府県はその年度だけを収録し、無い都道府県は過年度整備分をそのまま収録するので、data_year で絞らずそのまま使ってよい。

区域の外が「浸水しない」ことを意味するわけではなく、実際の高潮がこの想定より大きくなる場合もある。避難の判断には自治体の最新の情報を使う。

## landuse.land_use_by_mesh_100m

100m メッシュ単位の土地利用（ポリゴン）。L03-b-u（第3.1版・令和3年度）の都市地域土地利用細分メッシュデータ。3次メッシュを 1/10 に細分した 100m 四方の区画ごとに、土地利用を 17 種で分類する。

- mesh_code: 細分メッシュコード（L03b_u_001。10桁。3次メッシュコード8桁 + 1/10細分の行列2桁）
- mesh_1km_code: 1kmメッシュコード（細分メッシュコードの先頭8桁。基準地域メッシュ）
- landuse_code: 土地利用種別コード（L03b_u_002。0100=田、0200=その他の農用地、0500=森林、0600=荒地、0701=高層建物、0702=工場、0703=低層建物、0704=低層建物（密集地）、0901=道路、0902=鉄道、1001=公共施設等用地、1002=空地、1003=公園・緑地、1100=河川地及び湖沼、1400=海浜、1500=海水域、1600=ゴルフ場）
- landuse: 土地利用種別
- survey_date: 衛星写真撮影年月日（L03b_u_003。土地利用種別を判読した衛星写真の撮影日）
- geometry: メッシュポリゴン（EPSG:6668 / JGD2011。100m四方の区画）

整備範囲は都市地域（国土数値情報 平成18・23・30年度版都市地域データの範囲内）に限られ、令和3年度版は 1 次メッシュ 84 区画分＝北海道と東北北部を除く範囲のみが対象。範囲外のメッシュは行そのものが存在しないため、「土地利用が無い」ではなく「判読の対象外」を意味する。

mesh_1km_code は future_population_by_mesh_1km の mesh_code と同じ体系のため、1km メッシュ単位で将来推計人口と土地利用を突き合わせられる。

令和3年度版は平成28年度以前より高解像度の衛星画像を用いているため、同じ区画でも判読結果が変わっていることがある（提供元の注意喚起）。

## landuse.agricultural_areas

土地利用基本計画（国土利用計画法）に基づく農業地域と、その細区分である農用地区域のポリゴン。A12（2015年度）の農業地域データ。農業地域は、農用地として利用すべき土地があり、総合的に農業の振興を図る必要がある地域。

- prefecture_code: 都道府県コード（配布ファイルの都道府県）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- zone_code: 層コード（原典の層番号 LAYER_NO。5=農業地域、6=農用地区域）
- zone: 層（zone_code を名称にしたもの）
- fiscal_year: データ作成年度（FIS_YEAR。2002〜2014。ポリゴンを作成した年度で、指定の年ではない。値が無いポリゴンが 8,961 ある）
- area_km2: 面積（km²）（ポリゴンから計算した回転楕円体上の面積。原典の属性ではない）
- geometry: 区域ポリゴン（EPSG:4612 / JGD2000）
- source_sha256: この行を読んだファイルの SHA-256（landuse.source_file の sha256 に当たる）

173,867 ポリゴンを収録する。内訳は農業地域 10,854、農用地区域 163,013 で、どちらも 46 都道府県にある。1 行は原典の 1 図形で、離れた部分をまとめたマルチポリゴンが 786 行ある。行数は区域の数ではない。

都道府県の農用地区域の面積を、重なりを除いて求める（面積の比が正しい EPSG:6933 に変換してから測る）:

```sql
SELECT ST_Area(
    ST_Transform(ST_Union_Agg(geometry), 'EPSG:4612', 'EPSG:6933', always_xy := true)
) / 1e6 AS area_km2
FROM nlftp.landuse.agricultural_areas
WHERE prefecture_code = '15' AND zone = '農用地区域';
```

### 農業地域データの注意点

- 岡山県は利用条件が非商用のため収録していない。行が無い岡山県は「農業地域が無い」という意味ではない。
- 原典に同じ場所のポリゴンが重複して入っている県がある。沖縄県の農業地域は、年度のある行と無い行がほぼ同じ形で重なり、area_km2 の合計は 2,449km²、重なりを除いた面積は 1,319km²。新潟県の農用地区域は合計 2,022km²、重なりを除くと 1,966km²。どちらの行が正しいかは原典から分からないので、行は原典のまま残している。面積は area_km2 を合計せず、上の例のように ST_Union_Agg でまとめてから求める。
- 重なりを除いた面積の全国計（岡山県を除く）は、農業地域 169,210km²、農用地区域 62,837km²。農用地区域は農業地域の内側にあるので、2 つの層の面積を足し合わせない。
- 市町村名は原典の一部のポリゴンにしか無く、複数の市町村名をつないだ値もあるので収録していない。市区町村ごとの面積は boundary.municipalities と重ねて求める。
- 農用地区域は、原典が土地利用基本計画でも参考表示の扱いで精度は保証できないとしている。規制区域の判定には使えない。
- 不正な形状のポリゴンが 541 あり、ST_MakeValid で修復している。

## landuse.national_forest_subcompartments

国有林野の小班（国有林を管理する最小の区画）のポリゴンと、樹種・林齢・材積・面積・保安林の指定。A45（2019年度、2018年4月1日時点）の国有林野データ。1 行 = 1 小班で、47 都道府県の 967,611 行、面積の合計は 756 万 ha。民有林は含まない。

- subcompartment_id: 小班ID（A45_001）
- prefecture_code / prefecture: 都道府県コード・都道府県名（配布ファイルの都道府県）
- city_and_county: 市区町村名（A45_014。原典に市区町村コードは無い）
- regional_office_code / regional_office: 森林管理局（A45_002 と、コードから引いた正式名称）
- district_office_code / district_office: 森林管理署（A45_003 と、コードから引いた正式名称。コードは森林管理局ごとの番号なので、森林管理局コードと組で使う）
- planning_area: 森林計画区（A45_024）
- national_forest_name: 国有林名称（A45_013）
- compartment_number / compartment_branch_number: 林班主番・林班枝番（A45_004 / A45_005）
- subcompartment_name / subcompartment_branch_number: 小班名称・小班枝番（A45_010 / A45_007）
- area_ha: 小班全体の面積（A45_027。ヘクタール）
- timber_volume_m3: 材積（A45_012。立方メートル）
- stand_type: 林種の細分（A45_025 の名称。単層林・天然生林など）
- function_type: 機能類型（A45_026 の名称。水源涵養タイプなど）
- species_1〜3: 樹種（A45_015 / A45_018 / A45_021。面積の割合が大きい順）
- planned_stand_age_1〜3: 樹立林齢（A45_016 / A45_019 / A45_022。森林計画の樹立年度の時点の林齢）
- stand_age_1〜3: 最新林齢（A45_017 / A45_020 / A45_023。樹立林齢に経過年数を足した林齢）
- protection_forest_1〜4: 保安林（A45_028〜A45_031 の名称。2019年度版では 4 つ目に値のある小班は無い）
- is_protected_forest: 保護林に設定されているか（A45_032）
- green_corridor: 緑の回廊（A45_033 の名称）
- geometry: 小班のポリゴン（EPSG:6668 / JGD2011）
- source_sha256: この行を読んだファイルの SHA-256（landuse.source_file の sha256 に当たる）

### 国有林野データの注意点

- 原典は 1,165,649 ポリゴンで、離れた部分を持つ小班を複数の行に分け、小班全体の面積と材積を各行に繰り返す。原典の行のまま面積を合計すると 1,045 万 ha になる。このテーブルは小班ごとに 1 行にまとめているので、そのまま合計できる。
- 区画だけがあり属性の無い小班が 3,433 行あり、面積・材積・樹種などは NULL。原典ではこれらの面積と材積が 0 になっている。
- 小班ID 00500006000000099905200（和歌山県）だけは、属性のある行と属性の無い行の 2 行がある。原典で離れた場所の別の区画に同じ ID が付いている。
- 面積は原典の値で、ポリゴンから計算した面積とは一致しないことがある。1ha を超える小班 728,345 のうち、差が 10% を超えるのは 142,232。
- 樹種は原典の表記で、アオトド・琉球マツ・他Ｌ・他Ｎだけをコードリストの名称（オオシラビソ・リュウキュウマツ・その他広葉樹・その他針葉樹）に変換している。樹種 134 種のうち 43 種はコードリストに無い表記で、「天スギ」「天ヒノキ」など「天」で始まる 7 種のほか、ウラジロモミ・ストローブマツ・グイマツなどがある。
- 不正な形状のポリゴンが 45,452 あり、ST_MakeValid で修復している。

## landuse.source_file

国土数値情報ダウンロードサイトから取得した農業地域データと国有林野データの zip の一覧。1 行 = 1 ファイルで、データごと・都道府県ごとに 1 つ。

## facility.welfare_facilities

2023年度と2021年度の国土数値情報（P14）から、福祉施設の位置・名称・所在地・分類・管理者を収録しています。行政区域コードで人口などの統計データと結合できます。

- prefecture: 都道府県名（P14_001）
- city: 市区町村名（P14_002）
- city_code: 行政区域コード（P14_003）
- address: 所在地（P14_004。市区町村名を省いた所在地）
- major_class_code: 福祉施設大分類コード（P14_005。保護施設=01、老人福祉施設=02、障害者支援施設等=03、身体障害者社会参加支援施設=04、児童福祉施設等=05、母子・父子福祉施設=06、その他の社会福祉施設等=99）
- major_class: 福祉施設大分類
- middle_class_code: 福祉施設中分類コード（P14_006）
- middle_class: 福祉施設中分類
- minor_class_code: 福祉施設小分類コード（P14_007）
- minor_class: 福祉施設小分類（公式コードリストで名称が定義されない中間ノードは NULL）
- institution_name: 名称（P14_008）
- administrator_code: 管理者コード（P14_009。その他=0、国=1、都道府県=2、市区町村=3、民間=4、法人=5、不明=9。製品仕様書 第3.0版の定義に従う）
- administrator: 管理者
- position_accuracy_code: 位置正確度コード（P14_010。位置特定=1、小字・街区レベル=2、大字・町丁目レベル=3、市区町村レベル=4、都道府県レベル=5。2〜5 は代表点）
- position_accuracy: 位置正確度
- geometry: 福祉施設ポイント（EPSG:6668 / JGD2011）

2026年12月11日の検証では、2023年度版は26都道府県で140,564件、2021年度版は8県で20,759件でした。2021年度版は宮城県（仙台市を除く）、岐阜県（岐阜市を除く）、滋賀県、沖縄県（那覇市を除く）、静岡市、神戸市、松江市、高知市です。各行の `source_sha256` を `facility.source_file` と結合し、出典URLの `P14-23` または `P14-21` で年度を識別できます。

## facility.public_facilities

市町村役場等及び公的集会施設の位置（ポイント）。P05（2022年・令和4年版）の市町村役場等及び公的集会施設データ。全国の本庁（市役所・区役所・町役場・村役場）・支所・出張所・連絡所・その他の行政サービス施設・公立公民館・集会施設の名称・所在地・施設分類を収録する。行政区域コードで境界・人口・統計データと結合できる。

- city_code: 行政区域コード（P05_001。5桁。政令指定都市は区単位）
- prefecture_code: 都道府県コード（行政区域コードの先頭2桁）
- prefecture: 都道府県名
- city_and_county: 市区町村名（原典に無いため行政区域データ N03 令和7年版から補った値）
- ward: 政令市の区名（政令指定都市の区のみ。それ以外は NULL）
- facility_class_code: 施設分類コード（P05_002。本庁=1、支所・出張所・連絡所=2、その他の行政サービス施設=3、公立公民館=4、集会施設=5）
- facility_class: 施設分類
- facility_name: 名称（P05_003）
- address: 所在地（P05_004）
- geometry: 施設ポイント（EPSG:6668 / JGD2011）

79,532 件を収録する。内訳は集会施設 49,488 件・公立公民館 21,302 件・支所等 4,272 件・その他の行政サービス施設 2,562 件・本庁 1,908 件。

### 市町村役場等及び公的集会施設データの注意点

本庁は自治体の代表点として使えるが、行政区域と 1 対 1 ではない。政令指定都市は区役所も本庁なので市に 1 点ではなく、市役所と区役所が同じ区にあると 2 点になる。逆に本庁が 1 件も無い行政区域も 25 ある（北方領土の 6 村のように施設が存在しないものと、原典の分類が支所やその他の行政サービス施設になっているもの）。

原典は各市区町村の公式ウェブサイトと全国公民館名鑑で、提供元も全ての施設情報を取得できていない可能性があると注記している。

原典は市区町村名の属性を持たないため、行政区域データ（令和7年版）から補っている。データ基準年月（2022年4月）以降に廃置分合のあった行政区域コードは行政区域データ側に無いので、city_and_county / ward が NULL になる（浜松市の旧 7 区の 186 件）。

## zoning.historic_districts

伝統的建造物群保存地区のポリゴン。A43（2018年度、データ基準日は2019年1月1日）の伝統的建造物群保存地区データ。城下町・宿場町・門前町など歴史的な集落や町並みを保存するために市町村が定めた保存地区の範囲を収録する（43都道府県・97市区町村・117地区・126ポリゴン）。

- prefecture_code: 都道府県コード（市区町村コードの上2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_code: 市区町村コード（A43_003。5桁）
- city_and_county: 市区町村名（A43_002）
- district_name: 地区名称（A43_004）
- designation_code: 指定コード（A43_005。1=国指定、2=県指定）
- designation: 指定（指定コードの名称）
- district_type: 種別（A43_007。城下町・宿場町・港町など。複数の種別を持つ地区は「,」または「・」でつなぐ。県指定の1地区は NULL）
- address: 所在地（A43_006。「他」で終わるものは一部だけを書いたもの）
- selected_date: 選定日（A43_008）
- area_ha: 面積（A43_009。ヘクタール。小数点2桁）
- heritage_url: 文化遺産オンラインURL（A43_010。2地区は NULL）
- geometry: 保存地区ポリゴン（EPSG:6668 / JGD2011）

指定は国指定が125行、県指定が1行（智頭町板井原集落）。基準日より後に選定された地区と変更された範囲は含まない。

1 つの地区が複数のポリゴンに分かれて、同じ地区名称が複数の行に入ることがある（佐渡市宿根木 8 行・萩市堀内地区 2 行・白川村荻町 2 行）。行の数は地区の数ではないので、地区の数は地区名称と市区町村コードの組で数える。面積と選定日は地区単位の値で、分かれた行にも同じ値が入る。

## zoning.use_districts

用途地域のポリゴン。A29（第2.1版・令和元年度）の用途地域データ。都市計画法に基づく用途地域の種類と、その地域に指定された建ぺい率・容積率を収録する。行政区域コードで境界・人口・統計データと結合できる。

- city_code: 行政区域コード（A29_001。5桁）
- prefecture_code: 都道府県コード（行政区域コードの上2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称。原典の A29_002 は「鹿児島」「鹿児島県」のように表記が揺れるため使わない）
- city_and_county: 市区町村名（A29_003）
- zoning_code: 用途地域分類コード（A29_004。第一種低層住居専用地域=1、第二種低層住居専用地域=2、第一種中高層住居専用地域=3、第二種中高層住居専用地域=4、第一種住居地域=5、第二種住居地域=6、準住居地域=7、近隣商業地域=8、商業地域=9、準工業地域=10、工業地域=11、工業専用地域=12、田園住居地域=21、不明=99）
- zoning_name: 用途地域名
- building_coverage_ratio: 建ぺい率（A29_006。%。原典で不明（9999）または 0 のときは NULL）
- floor_area_ratio: 容積率（A29_007。%。原典で不明（9999）または 0 のときは NULL）
- geometry: 用途地域ポリゴン（EPSG:6668 / JGD2011）

収録範囲は「オープンデータ公開可」とされた市区町村に限られる。条件付き公開（有償利用不可・再配信不可）・公開不可・回答なしの市区町村は収録しないため、用途地域を定める全市区町村を網羅したデータではない。地域間の比較や面積の合計を出すときは、対象の市区町村が収録されているかを先に確認する。

収録範囲: 用途地域データは原典資料を作成した市区町村ごとに公開条件が異なるため、提供元の「公開に関する利用条件」でオープンデータ公開可とされた市区町村のみを収録する。

建ぺい率・容積率は用途地域および指定地域別の指定値（%）で、原典で不明（9999）とされているものと、指定値としてありえない 0 は NULL。

## education.elementary_school_districts

小学校の通学区域ポリゴン。A27（2023年度）の小学校区データ。1 行 = 1 小学校の学区で、市区町村の教育委員会等が指定する通学範囲を収録する。

- city_code: 行政区域コード（A27_001。小学校が存在する市区町村の5桁コード）
- prefecture_code: 都道府県コード（行政区域コードの上2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_and_county: 市区町村名（提供元の利用条件一覧から引いた名称。原典の属性には市区町村名が無い）
- school_code: 学校コード（A27_003。文部科学省の学校コード。原典で未設定の区域と、コードの形式でない値は NULL）
- school_name: 名称（A27_004）
- establisher: 設置主体（A27_002。「◯◯市立」など。表記は市区町村により揺れる）
- address: 所在地（A27_005）
- geometry: 通学区域ポリゴン（EPSG:6668 / JGD2011）

47都道府県 1,564 市区町村・14,358 区域を収録する。学校コードで facility.schools と結合すれば学区と学校の位置を突き合わせられる。2023年度の学校データ（P29）との学校コード一致率は99.3%（14,256 / 14,358区域）。コードの存在だけを照合した結果なので、結合後の行数は学校ごとのキャンパス数で増える場合がある。私立小学校・特別支援学校・国立大学附属小学校は対象外。義務教育学校の前期課程など、小学校コード（先頭が B）ではないコードを持つ区域も 140 件含まれる。

収録範囲: 通学区域データは原典資料を作成した市区町村ごとに公開条件が異なるため、提供元の「公開に関する利用条件」で利用条件がオープンデータ公開とされた市区町村のみを収録する。条件公開・商用利用不可・商用利用および再配布不可・公開不可の市区町村は含まない。加えて、資料を収集できず提供元が区域を作成していない市区町村もある。全国の小学校区を網羅したデータではない点に注意。

通学区域はおおよその範囲で、空間的な誤差を含む。順次見直されるため最新の指定状況が反映されていない場合があり、公式な資料としては扱えない。

## education.junior_high_school_districts

中学校の通学区域ポリゴン。A32（2023年度）の中学校区データ。1 行 = 1 中学校の学区で、市区町村の教育委員会等が指定する通学範囲を収録する。

- city_code: 行政区域コード（A32_001。中学校が存在する市区町村の5桁コード）
- prefecture_code: 都道府県コード（行政区域コードの上2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- city_and_county: 市区町村名（提供元の利用条件一覧から引いた名称。原典の属性には市区町村名が無い）
- school_code: 学校コード（A32_003。文部科学省の学校コード。原典で未設定の区域と、コードの形式でない値は NULL）
- school_name: 名称（A32_004）
- establisher: 設置主体（A32_002。「◯◯市立」など。表記は市区町村により揺れる）
- address: 所在地（A32_005）
- geometry: 通学区域ポリゴン（EPSG:6668 / JGD2011）

47都道府県 1,562 市区町村・7,057 区域を収録する。学校コードで facility.schools と結合できる（一致率99.1%、6,996 / 7,057区域）。私立中学校・特別支援学校・国立大学附属中学校は対象外。

### 通学区域データの注意点

小学校区・中学校区に共通する。

- 収録範囲は、提供元の利用条件一覧で利用条件が「オープンデータ公開」とされた市区町村に限られる。条件公開（21）・商用利用不可（16）・商用利用および再配布不可（9）・公開不可および作成不可の市区町村は収録しない。加えて、提供元が資料を収集できず区域を作成していない市区町村もある。全国の学区を網羅したデータではないので、学区の無い地域は「学区が無い」ではなく「収録していない」と読む。公開条件は小学校区と中学校区で別々に定められているため、収録される市区町村も両者で一致しない。
- 通学区域はおおよその範囲で空間的な誤差を含み、順次見直されるため最新の指定状況が反映されていない場合がある。公式な資料としては扱えないので、区域の詳細は各市区町村の教育委員会に確認する。
- 学校コードは原典で未設定の区域があり、「閉校」のようにコードでない値が入っている行もある。英字1桁 + 数字12桁の形式でない値は NULL にしている。

## medical.secondary_medical_areas

二次医療圏の区域ポリゴン。A38（2020年度）の医療圏データ。1 行 = 1 医療圏で、一般の入院に係る医療を提供する単位として都道府県が医療計画の中で設定した圏域を収録する。原典は離島や飛び地の分だけ区域が複数のポリゴンに分かれているため、医療圏ごとに ST_Union_Agg で結合している。

- secondary_area_code: 二次医療圏コード（A38b_003。4桁。上2桁は都道府県コード）
- secondary_area_name: 二次医療圏名（A38b_004）
- prefecture_code: 都道府県コード（2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- planned_area_km2: 面積（A38b_005。都道府県が医療計画に載せた値、km2）
- surveyed_area_km2: 面積（A38b_006。国土地理院「全国都道府県市区町村別面積調」の市区町村別面積を構成市区町村について合計した値、km2）
- planned_population: 人口（A38b_007。都道府県が医療計画に載せた値、人）
- population: 総人口（A38b_008。住民基本台帳の市区町村別総人口を構成市区町村について合計した値、人）
- population_under_15 / population_15_to_64 / population_65_and_over: 年齢3区分別人口（A38b_009〜011。住民基本台帳、人）
- geometry: 医療圏ポリゴン（EPSG:6668 / JGD2011）

47都道府県 335圏域を収録する。面積と人口は出どころが2通りある。医療計画の値（planned_）は計画の策定時点が都道府県ごとにまちまちで基準日がそろわないため、医療圏をまたいで比べるときは基準のそろう surveyed_area_km2 と population 以下を使う。

区域は2020年度時点の医療計画に基づく。医療計画は数年ごとに見直され、市町村合併や圏域の再編で範囲が変わるため、最新の指定状況とは異なることがある。

## medical.tertiary_medical_areas

三次医療圏の区域ポリゴン。A38（2020年度）の医療圏データ。1 行 = 1 医療圏で、臓器移植や重症熱傷など特殊な医療を提供する単位の圏域を収録する。

- prefecture_code: 都道府県コード（2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- tertiary_area_name: 三次医療圏名（A38c_002。都道府県全域が1つの圏域である場合は NULL）
- geometry: 医療圏ポリゴン（EPSG:6668 / JGD2011）

52圏域を収録する。三次医療圏は原則として都道府県の区域と一致し、圏域を分けているのは北海道だけで6圏域（道央・道南・道北・オホーツク・十勝・釧路・根室）に分かれる。残る46都府県は各1圏域で、名称は NULL になる。

1 行 = 1 医療圏で、原典で区域が複数のポリゴンに分かれている分は結合してある。

区域は2020年度時点の医療計画に基づく。医療計画は数年ごとに見直されるため、最新の指定状況とは異なることがある。

## medical.municipality_medical_areas

市区町村と二次医療圏の対応表。A38（2020年度）の一次医療圏データ。1 行 = 1 市区町村で、二次医療圏は複数の市区町村から成るため二次医療圏コードは重複する。

- city_code: 行政区域コード（A38a_001。5桁）
- city_and_county: 市区町村名（A38a_002）
- prefecture_code: 都道府県コード（行政区域コードの上2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- secondary_area_code: 二次医療圏コード（A38a_003。secondary_medical_areas の secondary_area_code と結合できる）
- secondary_area_name: 二次医療圏名（A38a_004）
- primary_area_defined: 一次医療圏の設定（A38a_005。都道府県が医療計画等で一次医療圏を定義しているか）

1,896 市区町村を収録する（政令指定都市は区単位で、198 の行政区を含む）。一次医療圏の区域は市区町村と一致するため、区域は boundary.municipalities を使う。この表はジオメトリを持たない。

primary_area_defined は都道府県単位で決まり、一次医療圏を医療計画等で定義していないのは7府県（岩手・山形・石川・静岡・愛知・京都・宮崎）。false でも、その市区町村がどこかの二次医療圏に属することは変わらない。

行政区域コードは2020年度時点のもので、その後の市町村合併は反映されていない。

### 医療圏データの注意点

- 区域は2020年度時点の医療計画に基づく。医療計画は数年ごとに見直され、市町村合併や圏域の再編で範囲が変わるため、最新の指定状況とは異なることがある。
- 二次医療圏の面積・人口は原典では医療圏に属する全ポリゴンに同じ値が入っている。公開テーブルは医療圏ごとに1行へ集約して代表値を取り、集約前の値が医療圏の中でそろっていることを dbt テストで確かめている。
- 構成市区町村は二次医療圏データ（カンマ区切りの一覧）と一次医療圏データ（市区町村ごとの行）の2か所にあり、公開する対応表は後者から作る。両者に食い違いが無いことを dbt テストで確かめている。
- 対応表は市区町村ごとの属性を一意にして作るため、名称や医療圏の表記がポリゴン間で揺れると1つの市区町村が複数行に分かれる。行政区域コードが重複していないことを dbt テストで確かめている。

## region.depopulated_areas

過疎地域として指定された区域のポリゴン。A17（2017年（平成29年）版）の過疎地域データ。過疎地域自立促進特別措置法に基づき公示された市町村・旧市町村の区域で、行政区域コードで境界・人口・統計データと結合できる。

- depopulated_area_code: 過疎地域コード（A17_001。5桁 = 都道府県コード2桁 + 通し番号3桁。この表で一意）
- city_code: 全国地方公共団体コード（A17_002。5桁。2017年時点）
- prefecture_code: 都道府県コード（行政区域コードの先頭2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- subprefecture_name: 支庁・振興局名（A17_004。北海道のみ）
- district_name: 郡・政令都市名（A17_005。郡に属さない市は NULL）
- city_and_county: 市区町村名（A17_006。2017年時点）
- former_city_and_county: 旧市町村名（A17_008。一部過疎の区域のみ）
- category_code: 過疎区分コード（A17_009。1=過疎市町村、2=過疎地域とみなされる市町村、3=過疎地域とみなされる区域）
- category: 過疎区分（コードから引いた名称）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

816 区域を収録する。過疎市町村 646・過疎地域とみなされる市町村 25・過疎地域とみなされる区域（一部過疎）145 で、46 都道府県に分布する。

### 過疎地域データの注意点

- 収録は提供元の最新版である 2017年（平成29年）時点の指定で、現在の指定ではない。根拠法の過疎地域自立促進特別措置法は 2021年3月末で失効し、過疎地域の持続的発展の支援に関する特別措置法に引き継がれて指定も見直されている。
- 原典は区域を島や飛び地ごとのポリゴンに分けて持つ（全国 81,721 ポリゴン）。公開テーブルは過疎IDでまとめて 1 行 = 1 指定区域にしている。
- 過疎IDと行政区域コードは 1 対 1 に対応する。ただし category_code が 3（一部過疎）の 145 区域は市町村の一部だけが指定されているため、区域のポリゴンは市区町村の境界と一致しない。市町村単位で「過疎地域かどうか」を見るときは区分を確かめる。
- 過疎地域の指定が無い神奈川県は行そのものが無い。
- 行政区域コードは2017年時点の5桁（チェックディジット無し）。その後の廃置分合は反映されていないため、boundary.municipalities（令和7年版）と結合するときはコードの変更を確かめる。
- 原典には属性がすべて空の退化ポリゴンが岩手県に 1 件あり、どの区域にも結び付けられないため取り込んでいない。

## region.special_soil_areas

特殊土壌地帯として指定された区域のポリゴン。A23（2016年（平成28年）版）の特殊土壌地帯データ。特殊土じょう地帯災害防除及び振興臨時措置法に基づいて指定された市町村・旧市町村の区域で、シラス・ボラ・コラ・赤ホヤ・花崗岩風化土・ヨナ・富士マサなど、雨水で侵食されやすく災害の起きやすい土壌に広く覆われた地域が対象になる。

- special_soil_area_code: 特殊土壌地帯コード（A23_001。5桁 = 都道府県コード2桁 + 通し番号3桁。この表で一意）
- city_code: 全国地方公共団体コード（A23_002。5桁。2016年時点）
- prefecture_code: 都道府県コード（行政区域コードの先頭2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- subprefecture_name: 支庁・振興局名（A23_004。北海道に指定が無いため全行 NULL）
- district_name: 郡・政令都市名（A23_005）
- city_and_county: 市区町村名（A23_006。2016年時点）
- source_city_and_county: 原典市区町村名（A23_007。指定を示した時点の表記で、郡名や「〇〇市の一部」の形で入る）
- former_city_and_county: 旧市町村名（A23_008。一部だけが指定された区域の範囲。42 区域）
- category_code: 特殊土壌区分コード（A23_009。1〜8）
- category: 特殊土壌区分（コードから引いた名称。例 5=花崗岩風化土、7=富士マサ）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

270 区域を収録する。指定があるのは静岡・兵庫・鳥取・島根・岡山・広島・山口・愛媛・高知・福岡・熊本・大分・宮崎・鹿児島の 14 県だけで、ほかの道府県は行そのものが無い。

1 行 = 1 指定区域で、島や飛び地はマルチポリゴンにまとめてある。270 区域あり、特殊土壌IDと行政区域コードは 1 対 1 に対応する。提供元の最新版である 2016年（平成28年）時点の指定で、現在の指定ではない。

## region.specified_rural_areas

特定農山村地域として指定された区域のポリゴン。A25（2016年（平成28年）版）の特定農山村地域データ。特定農山村地域における農林業等の活性化のための基盤整備の促進に関する法律（特定農山村法）に基づいて指定された市町村・旧市町村の区域で、農林業の生産条件が不利な山間の地域が対象になる。

- specified_rural_area_code: 特定農山村地域コード（A25_001。5桁 = 都道府県コード2桁 + 通し番号3桁。この表で一意）
- city_code: 全国地方公共団体コード（A25_002。5桁。2016年時点）
- prefecture_code: 都道府県コード（行政区域コードの先頭2桁）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- subprefecture_name: 支庁・振興局名（A25_004。北海道のみ）
- district_name: 郡・政令都市名（A25_005）
- city_and_county: 市区町村名（A25_006。2016年時点）
- source_city_and_county: 原典市区町村名（A25_007。指定を示した時点の合併前の市区町村名）
- former_city_and_county: 旧市町村名（A25_008。原典資料が旧市町村名で示す範囲。488 区域）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

1,728 区域を 47 都道府県で収録する。

### 特殊土壌地帯・特定農山村地域データの注意点

- 収録は提供元の最新版である 2016年（平成28年）時点の指定で、現在の指定ではない。行政区域コードも2016年時点の5桁（チェックディジット無し）で、boundary.municipalities（令和7年版）と結合するときはコードの変更を確かめる。
- 原典は区域を島や飛び地ごとのポリゴンに分けて持つ（特殊土壌地帯 22,743・特定農山村地域 71,129 ポリゴン）。公開テーブルは ID でまとめて 1 行 = 1 指定区域にしている。
- 特殊土壌地帯は ID と行政区域コードが 1 対 1 に対応する。特定農山村地域は合併前の市町村の単位で指定されているため、行政区域コード 960 のうち 351 が複数の区域を持つ。市町村単位で見るときは city_code で集約する。
- 旧市町村名が空でも市町村の全域が指定されているとは限らない。特定農山村地域では原典市区町村名（合併前の市町村）が範囲を示し、特殊土壌地帯の旧市町村名は42区域のうち25区域が「旧長尾村及び旧淡河村を除く」のように指定から外れる範囲を示す。
- 特定農山村地域の配布ページは根拠法を過疎地域自立促進特別措置法と記載しているが、特定農山村地域の指定は特定農山村法による。
- 特定農山村地域の原典の名称には「十¥勝」「能¥美市」「西予¥市」のように円記号が混ざる（56 区域）。Shift_JIS の 2 バイト目が 0x5C の文字（十・能・予）の後ろに残ったもので、取り込み時に取り除いている。

## region.metropolitan_areas

三大都市圏計画区域のポリゴン。A03（2025年度版）の三大都市圏計画区域データ。1 行 = 圏域・市区町村・区域・陸水等区分の組み合わせで、島や飛び地はマルチポリゴンにまとめてある（1,688行）。首都圏 504 行・中部圏 584 行・近畿圏 600 行。

- metropolitan_area_code: 圏域コード（SYUTO・CHUBU・KINKI。配布ファイルの単位）
- metropolitan_area: 圏域（首都圏・中部圏・近畿圏）
- city_code: 行政区域コード（A03_001。2025年時点の5桁コード。政令指定都市は区のコード）
- prefecture_code: 都道府県コード（行政区域コードの先頭2桁）
- prefecture: 都道府県名（A03_002）
- district_name: 郡市名（A03_003。郡名・政令指定都市名・東京都の支庁名）
- city_and_county: 区町村名（A03_004）
- section_type_code: 区域区分コード（A03_006。圏域ごとにコードの意味が違う。0 は無指定）
- section_type: 区域区分（圏域ごとのコードリスト SectionTypeCd の名称）
- section_code: 区域コード（A03_007。無指定は NULL）
- section_name: 区域名（コードリスト SectionCd の名称。「区域の種類.区域名」の形）
- surface_type_code: 陸水等区分コード（A03_005。1 陸地 / 2 湖沼 / 3 湖沼内の島 / 4 海上）
- surface_type: 陸水等区分
- note: 備考（A03_008）
- area_km2: 面積（km²）（ポリゴンから計算した回転楕円体上の面積。原典の属性ではない）
- geometry: 区域ポリゴン（EPSG:6668 / JGD2011）

### 三大都市圏計画区域データの注意点

- 区域の指定が無い部分も「無指定」（区域区分 0）の行で入るので、各圏域の全体を覆う。首都圏は1都7県・384市区町村、中部圏は9県・327市区町村、近畿圏は2府6県・291市区町村。福井・滋賀・三重の 65 市町は中部圏と近畿圏の両方に入り、同じ場所に 2 つの行がある。
- 区域区分のコードは圏域ごとに意味が違う。首都圏の 1 は既成市街地、中部圏の 1 は都市整備区域、近畿圏の 1 は既成都市区域。
- 区分どうしの重なりの扱いも圏域で違う。首都圏の近郊緑地保全区域（区分 4）は近郊整備地帯（区分 2）と重ならないので、近郊整備地帯の全体は区分 2 と 4 を合わせたもの。中部圏は保全区域と都市整備区域の重なる部分を区分 4 として切り出していて、区域コードに「C01,C03AK」のように 2 つのコードが入る。近畿圏の近郊緑地保全区域（区分 5、816km²）は保全区域（区分 4）のポリゴンと重ねて入っていて、近畿圏の面積を区分ごとに足すと二重に数える。
- 行政区域コードは 937 種で、すべて行政区域（2025年版）に存在する。近畿圏の瀬戸内海の海上（725km²）の 1 行だけは行政区域コードと市区町村名が NULL。
- 備考が入るのは 6 行（奥大井県立自然公園・姫路市の除外区域など）。
- 原典のポリゴンのうち 3 つは不正な形状だったので ST_MakeValid で修復している。
- 原典には属性がポリゴンの位置と合わない行が 3 つあり、行政区域（2025年版）と重ねてポリゴンの側を正として直している。中部圏の御浜町のポリゴンに紀宝町のコード 24562 が入っていた行（24561 に直す）、首都圏で川崎市宮前区のコード 14136 のポリゴンに横浜市都筑区の名称が入っていた行（宮前区に直す）、近畿圏の四條畷市の 1 行だけ「四条畷市」だった表記。同じ行政区域コードに別の名称が混ざっていないことを dbt テストで確かめる。

首都圏整備法・中部圏開発整備法・近畿圏整備法に基づいて指定された既成市街地・近郊整備地帯・都市開発区域・保全区域・近郊緑地保全区域などの範囲を、行政区域（令和7年版）の境界で切り分けたもの。

区域の範囲は概ねの位置を示すもので、境界付近では実際の政策区域と異なることがある。最新の指定でないこともある。不動産の重要事項説明等の根拠には使えない。

## region.natural_park_areas

国立公園・国定公園・都道府県立自然公園の区域のポリゴン。A10（2015年度）の自然公園地域データ。土地利用基本計画（国土利用計画法）に基づいて指定された自然公園地域の区域全体と、その細区分の特別地域・特別保護地区の 3 層を、都道府県ごとのポリゴンで持つ。自然公園法に基づく版（2010年度）とは別の製品。

- prefecture_code: 都道府県コード（配布ファイルの都道府県。公園が県境をまたぐときは県ごとに分かれて入る）
- prefecture: 都道府県名（都道府県コードから引いた名称）
- zone_code: 層コード（原典の層番号 LAYER_NO。11=自然公園地域、12=特別地域、13=特別保護地区）
- zone: 層（zone_code を名称にしたもの）
- data_year: データ作成年度（FIS_YEAR。2002〜2014。ポリゴンを作成した年度で、指定の年ではない。値が無いポリゴンが 1,324 ある）
- area_km2: 面積（km²）（ポリゴンから計算した回転楕円体上の面積。原典の属性ではない）
- geometry: 区域ポリゴン（EPSG:4612 / JGD2000）

18,961 ポリゴンを収録する。内訳は自然公園地域 8,643（46 都道府県）、特別地域 8,841（46 都道府県）、特別保護地区 1,477（43 都道府県）。1 行 = 1 ポリゴンで、島や飛び地は別の行になる。

### 自然公園地域データの注意点

- 岡山県は利用条件が非商用のため収録していない。行が無い岡山県は「公園が無い」という意味ではない。
- 特別地域・特別保護地区は、原典が土地利用基本計画でも参考表示の扱いで精度は保証できないとしている。規制区域の判定には使えない。
- 公園名と、国立・国定・都道府県立の区別は原典に無い（原典の名称の属性はすべて '0'）。「国立公園の面積」は求められない。
- 特別保護地区の行が無いのは 3 県で、原典にその層のデータが無い。
- 同じ層のポリゴンは重ならず、都道府県ごとの面積の合計は和集合の面積と一致する（東京都・北海道・滋賀県で確認）。特別地域は自然公園地域の内側、特別保護地区は特別地域の内側にある（東京都では特別保護地区のうち 0.4km² が特別地域からはみ出す）。層をまたいで面積を足し合わせない。
- 層ごとの面積の合計は、自然公園地域 66,125km²、特別地域 34,311km²、特別保護地区 3,427km²。海域に指定された区域も含む。
- 原典には不正な形状のポリゴンが 31 あり、ST_MakeValid で修復している。
- 2015年度版が提供元の最新で、現在の指定と異なることがある。不動産の重要事項説明等の根拠には使えない。

## water.lakes

湖沼のポリゴン。W09（2005年9月1日時点）の湖沼データ。天然の湖沼とダム湖・貯水池の範囲で、1 行 = 1 湖沼（556行・47都道府県）。

- record_number: レコード番号（原典のシェープファイルでのレコード番号。0始まり）
- lake_name: 湖沼名（W09_001。原典の表記のままで、別名を括弧で併記した行がある）
- city_codes: 行政区域コード（W09_002。湖沼がまたぐ市区町村の2005年時点の5桁コードのリスト）
- prefecture_codes: 都道府県コード（行政区域コードの先頭2桁を重複なしで並べたリスト）
- max_depth_m: 最大水深（m）（W09_003。日本の湖沼アトラスに載る自然湖沼の58湖沼にだけ値がある）
- water_surface_elevation_m: 水面標高（m）（W09_004。ダム湖・貯水池を含む228湖沼にだけ値がある）
- area_km2: 面積（km²）（ポリゴンから計算した回転楕円体上の面積。原典の属性ではない）
- geometry: 湖沼ポリゴン（EPSG:4612 / JGD2000）

### 湖沼データの注意点

- 「大沼」「白樺湖」など同じ名前の湖沼が別の場所に 14 組あるので、名前だけで湖沼を特定しない。
- 最大水深と水面標高の無い行は「未記載」で、浅い・低いという意味ではない。水面標高のある 228 湖沼のうち 170 は最大水深の無い湖沼で、ダム湖や貯水池も多く含むので、水面標高の有無で自然湖沼を絞り込まない。原典では最大水深の無い湖沼のうち水面標高を持つ行の多くで最大水深に 0 が入っているが、水深 0m の湖沼は無いので NULL にしている。最大水深の最大は田沢湖の 423m。
- 面積の最大は琵琶湖の 669.82km²、中央値は 0.73km²、全 556 湖沼の合計は 2,758.4km²。形状は縮尺 1/25,000 の地図から取ったもので、小さな湖沼ほど誤差の割合が大きい。
- 行政区域コードは2005年時点のもので、2つ以上の市区町村にまたがる湖沼が 126、2つ以上の都道府県にまたがる湖沼が 22 ある。南部片富士湖（岩手県）の 33305 は 03305 の誤記とみられ、そのために都道府県コードに岡山県が入っている。boundary.municipalities（令和7年版）と結合するときはコードの変更を確かめる。
- hazard.low_lying_areas（低位地帯）にも湖沼は凹地として入るが、そちらは標高メッシュから抽出した範囲で、湖沼名を持たない。

数値地図25000（空間データ基盤）から形状を取り、湖沼名・行政区域コード・最大水深・水面標高を付けたもの。

値が無いのは「浅い」「低い」ではなく「未記載」。水面標高は原典の値のままで、0 の行もそのまま残している。

水域の面積を除いた可住地の議論や、土地利用・浸水想定と重ねるときに水面をどう扱ったかを明示するのに使える。

この地図の作成にあたっては、国土地理院長の承認を得て、同院発行の数値地図25000（空間データ基盤）、数値地図25000（地名・公共施設）を使用している（承認番号 平27情使、第585号）。

## terrain.elevation_slope_by_mesh_1km

3次メッシュ（約 1km 四方）ごとの標高と傾斜度。G04-a（2011年度整備）の標高・傾斜度3次メッシュデータ。1 行 = 1 メッシュ（488,300行）。標高は 10m メッシュの数値標高モデル、傾斜は 250m メッシュの標高から算出された値。

- mesh_code: メッシュコード（G04a_001。標準地域メッシュの3次メッシュ、8桁。population.future_population_by_mesh_1km の mesh_code と同じ体系）
- mean_elevation_m: 平均標高（m）（G04a_002）
- max_elevation_m: 最高標高（m）（G04a_003）
- min_elevation_m: 最低標高（m）（G04a_004）
- max_slope_deg: 最大傾斜角度（度）（G04a_006）
- max_slope_direction_code: 最大傾斜方向コード（G04a_007。0 方向なし、1〜8 が北から時計回りの 8 方位）
- max_slope_direction: 最大傾斜方向の名称
- min_slope_deg: 最小傾斜角度（度）（G04a_008）
- min_slope_direction_code: 最小傾斜方向コード（G04a_009。コード体系は最大傾斜方向と同じ）
- min_slope_direction: 最小傾斜方向の名称
- mean_slope_deg: 平均傾斜角度（度）（G04a_010）
- geometry: メッシュポリゴン（EPSG:4612 / JGD2000）
- source_sha256: 元のファイルの SHA-256

### 標高・傾斜度メッシュデータの注意点

- 標高は東日本大震災より前（2009年5月時点）の数値標高モデルから算出されている。震災で地盤が動いた地域や、その後の造成は反映されない。北方領土は 250m メッシュの標高モデル（2008年3月時点）から作られている。
- 488,300 メッシュのうち 100,046 は整備データが無く（海上など）、標高と傾斜の列が NULL。NULL は「標高が低い」「平らである」という意味ではない。
- 平均標高の最小は -4.7m、最高標高の最大は 3,773.6m（富士山の山頂を含むメッシュ）、最低標高の最小は -134.5m。最低標高が負の行は 1,018 ある。最大傾斜角度の最大は 50.4 度。
- 傾斜は 250m メッシュの標高から求めているので、1km メッシュの中にある急な崖や段差は平均される。傾斜方向が 0（方向なし）の行は、最大傾斜方向で 1,635、最小傾斜方向で 3,701。
- 海面下かどうかの区分（G04a_005）は、原典で全行 0（その他）に固定されているので収録していない。最低標高が負の行で判断する。
- 岩手県で確かめた範囲では、将来推計人口メッシュ 6,657 件がすべて mesh_code で結合でき、標高が入っている。

## boundary.prefectures_thinned

都道府県境界（頂点間引きのみ、小島除去なし）。簡素化手法の比較用。小島がドットとして大量に残る。

- prefecture_code: 都道府県コード
- prefecture: 都道府県名
- geometry: 境界ポリゴン（CRS: EPSG:4612 (JGD2011)）

## location_reference.blocks

住所の街区符号（住居表示を実施した地域の「○番」）または地番（それ以外の地域）ごとの代表点の緯度経度と平面直角座標。国土交通省が都市計画図などをもとに整備したもので、令和6年度（24.0a）版を都道府県ごとに取り込んだ。

整備の範囲は都市計画区域に相当する範囲だけで、市区町村の全域ではない。行が無い場所は「住所が無い」ではなく「整備の範囲外」。地番の地域では親番（「507」など）だけを持ち、枝番は無い。座標は街区・地番の代表点で、公共測量などの高い精度が要る測量や各種の証明には使えない。地名は市町村の資料や地図をもとにしたもので、国内の標準的な地名を指定するものではない。

同じ大字・丁目の同じ街区符号・地番が、離れた複数の地点に分かれて入る行がある。代表フラグ（is_representative）はそのうちの 1 行に便宜的に立てたもので、1 地点に絞るときはこれで絞る。原典には代表フラグの立つ行が無い街区符号・地番や、2 行ある街区符号・地番もわずかに残る。

原典の履歴フラグ（更新前・更新後）が 3（削除）の行は、削除された街区符号・地番なので取り込んでいない。残る行の履歴フラグは 0（変更なし）・1（新規作成）・2（名称変更）。

local_government_code は原典に無く、ABR の市区町村マスタ（boundary.raw_mt_city）と都道府県名・市区町村名で突き合わせて付けた 6 桁のコード。政令指定都市は区のコードになる。

出典: 「街区レベル位置参照情報　国土交通省」（令和6年度、24.0a、<都道府県コード>_2025.csv）。列名の英字化、座標の数値化、local_government_code の付与、都道府県名の末尾の数字の除去、削除された行の除外を加工として行っている。

- local_government_code: 市区町村コード（ABR の市区町村マスタと都道府県名・市区町村名で突き合わせて付けた 6 桁の全国地方公共団体コード。政令指定都市は区のコード）
- prefecture: 都道府県名
- city_and_county: 市区町村名（原典の表記のまま。郡名を含む町村と含まない町村があり、政令指定都市は市名と区名を続けて書く）
- larger_section_town_and_chome: 大字・丁目名
- small_administrative_unit: 小字・通称名
- block_number: 街区符号・地番（住居表示の地域では街区符号、それ以外の地域では地番の親番）
- plane_rectangular_zone: 座標系番号（平面直角座標系の系の番号）
- x: X座標（平面直角座標系の X 座標（m））
- y: Y座標（平面直角座標系の Y 座標（m））
- latitude: 緯度
- longitude: 経度
- is_residential_address: 住居表示フラグ（住居表示を実施した地域の街区符号なら true、地番なら false）
- is_representative: 代表フラグ（同じ街区符号・地番が複数の地点に分かれるとき、代表点の行で true）
- before_update_flag: 更新前履歴フラグ（前回の整備での変更。0 は変更なし、1 は新規作成、2 は名称変更）
- after_update_flag: 更新後履歴フラグ（今回の整備での変更。0 は変更なし、1 は新規作成、2 は名称変更）
- geometry: 代表点（緯度経度の点（世界測地系））

## location_reference.blocks_history

平成22年度（10.0a）から令和6年度（24.0a）までの街区レベル位置参照情報を、名前と番号（都道府県名・市区町村名・大字・丁目名・小字・通称名・街区符号・地番）ごとに 1 行にまとめたもの。町名の変更や区画整理、合併で今の版から消えた名前と番号も、最後に載った版の点で残る。

1 行 = 1 つの名前と番号。first_edition_year と last_edition_year は、その名前と番号が最初と最後に載った版の年（原典の CSV のファイル名の年。10.0a は 2011、24.0a は 2025）。last_edition_year が今の版の年（2025）より前の行は、今の版に無い名前と番号。点は最後に載った版の点で、同じ版で複数の地点に分かれるときは代表フラグの行の点。版ごとに座標がわずかにずれる行が多いため、点の違いでは行を分けない。

15.0a（平成27年度）までの版には小字・通称名の列が無く、大字・丁目名に小字まで続けて書いた行がある。その版の行は small_administrative_unit が NULL で、今の版の同じ場所とは別の行になる。

整備の範囲は各版の都市計画区域に相当する範囲だけ。地番の地域では親番だけを持つ。座標は街区・地番の代表点で、公共測量などの高い精度が要る測量や各種の証明には使えない。原典の履歴フラグが 3（削除）の行は取り込んでいない。

local_government_code は今の市区町村名に一致する行にだけ付けた 6 桁のコード（location_reference.blocks と同じ規則）。合併で無くなった市町村の名前の行は NULL で、city_and_county に当時の名前が残る。

出典: 「街区レベル位置参照情報　国土交通省」（平成22年度 10.0a 〜 令和6年度 24.0a）。列名の英字化、座標の数値化、名前と番号ごとの集約、local_government_code の付与、都道府県名の末尾の数字の除去、削除された行の除外を加工として行っている。

- local_government_code: 市区町村コード（今の市区町村名に一致する行の 6 桁の全国地方公共団体コード。合併で無くなった市町村の名前の行は NULL）
- prefecture: 都道府県名
- city_and_county: 市区町村名（原典の表記のまま。合併で無くなった市町村は当時の名前）
- larger_section_town_and_chome: 大字・丁目名（15.0a までの版では小字まで続けて書いた行がある）
- small_administrative_unit: 小字・通称名（15.0a までの版の行は NULL）
- block_number: 街区符号・地番（住居表示の地域では街区符号、それ以外の地域では地番の親番）
- first_edition_year: 最初の版の年（この名前と番号が最初に載った版の年（原典の CSV のファイル名の年。24.0a は 2025））
- last_edition_year: 最後の版の年（この名前と番号が最後に載った版の年。今の版の年（2025）なら今の版にもある）
- is_residential_address: 住居表示フラグ（最後に載った版で住居表示の街区符号なら true、地番なら false）
- latitude: 緯度（最後に載った版の点）
- longitude: 経度（最後に載った版の点）
- geometry: 代表点（緯度経度の点（世界測地系））

## location_reference.larger_section_towns

大字・町丁目ごとの代表点の緯度経度。国土交通省が整備したもので、令和6年度（19.0b）版を都道府県ごとに取り込んだ。街区レベル（location_reference.blocks）と違い全国を対象にしている。

座標は大字・町丁目の代表点で、公共測量などの高い精度が要る測量や各種の証明には使えない。地名は市町村の資料や地図をもとにしたもので、国内の標準的な地名を指定するものではない。

local_government_code は原典の 5 桁の市区町村コード（チェックディジット無し）を、ABR の市区町村マスタ（boundary.raw_mt_city）で 6 桁にしたもの。

出典: 「大字・町丁目位置参照情報　国土交通省」（令和6年度、19.0b、<都道府県コード>_2025.csv）。列名の英字化、座標の数値化、local_government_code の付与を加工として行っている。

- local_government_code: 市区町村コード（原典の 5 桁の市区町村コードを ABR の市区町村マスタで 6 桁にした全国地方公共団体コード）
- prefecture_code: 都道府県コード
- prefecture: 都道府県名
- city_and_county: 市区町村名
- larger_section_town_and_chome_code: 大字町丁目コード（原典の 12 桁のコード）
- larger_section_town_and_chome: 大字町丁目名
- larger_section_town_and_chome_class_code: 大字・字・丁目区分コード（原典の値のまま）
- source_material_code: 原典資料コード（原典の値のまま）
- latitude: 緯度
- longitude: 経度
- geometry: 代表点（緯度経度の点（世界測地系））

## 原典の説明

国土交通省「国土数値情報ダウンロードサイト」が公開する以下のデータを使用する。

行政区域データ（N03、令和7年版 / 世界測地系）から全国の都道府県・市区町村の境界ポリゴンを収録する。座標参照系は EPSG:4612（JGD2011）。

- 行政区域データ（N03-2025）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N03-2025.html

人口集中地区は「人口集中地区データ（A16、令和2年国勢調査）」を使用する。国勢調査の基本単位区のうち人口密度が高い区域を市区町村ごとにまとめた区域と、その人口・面積・世帯数を収録する。区域は原典が行政区域データに合わせて修正したもの。座標参照系は EPSG:6668（JGD2011）。人口集中地区データは整備年度によって使用許諾条件が異なり、1995年（平成7年）以降のものが商用可のため、令和2年国勢調査に基づく版のみを収録する。

- 人口集中地区データ（A16-2020）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A16-2020.html

将来推計人口は「1kmメッシュ別将来推計人口データ（R6国政局推計）」「500mメッシュ別将来推計人口データ（R6国政局推計）」「250mメッシュ別将来推計人口データ（R6国政局推計）」を使用する。推計値は総務省「令和2年国勢調査」と国立社会保障・人口問題研究所「日本の地域別将来推計人口（令和5年推計）」に基づき、2020〜2070年の5年ごとの値を収録する。500mメッシュと250mメッシュは同じ推計を細かい粒度で集計し直したもので、全国・都道府県の合計は1kmメッシュ版と一致する。メッシュポリゴンの座標参照系は EPSG:6668（JGD2011）。

- 1kmメッシュ別将来推計人口（R6国政局推計）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-mesh1000r6.html
- 500mメッシュ別将来推計人口（R6国政局推計）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-mesh500r6.html
- 250mメッシュ別将来推計人口（R6国政局推計）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-mesh250r6.html

鉄道データは「鉄道データ（N02、令和6年版）」を使用する。全国の鉄道路線・駅を収録する。座標参照系は EPSG:6668（JGD2011）。

- 鉄道データ（N02-2024）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N02-2024.html

駅別乗降客数は「駅別乗降客数データ（S12、2024年度版）」を使用する。全国の鉄道駅について 2011〜2024年度の1日あたり乗降客数を収録する。原典は鉄道事業者の提供資料で、各社が独自に算出した数値のため統一的な基準に基づくものではない。座標参照系は EPSG:6668（JGD2011）。

- 駅別乗降客数データ（S12-2024）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-S12-2024.html

医療機関データは「医療機関データ（P04、第3.0版 / 令和2年）」を使用する。全国の病院・診療所・歯科診療所の位置・診療科目・病床数・開設者分類を収録する。座標参照系は EPSG:6668（JGD2011）。

- 医療機関データ（P04-v3.0）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P04-v3_0.html

医療圏は「医療圏データ（A38、2020年度版）」を使用する。医療法に基づいて都道府県が定める医療計画の中で設定された一次・二次・三次医療圏の区域と、二次医療圏ごとの面積・人口を収録する。区域は原典が行政区域データ（N03）から作成したもの。座標参照系は EPSG:6668（JGD2011）。

- 医療圏データ（A38-2020）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A38-2020.html

学校データは「学校データ（P29、2023年度 / 令和5年度）」を使用する。全国の小学校・中学校・高等学校・大学・幼稚園・特別支援学校等の位置・学校分類・管理者を収録する。座標参照系は EPSG:6668（JGD2011）。

- 学校データ（P29・2023年度、CC BY 4.0）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P29-2023.html

バスは「バス停留所データ（P11、第3.0版 / 令和4年度）」と「バスルートデータ（N07、令和4年度）」を使用する。全国のバス停留所の位置・事業者・系統と、バス路線の経路を収録する。座標参照系は EPSG:6668（JGD2011）。いずれも旧版（P11 第2.0版 / 平成22年度・N07 平成23年度）は使用許諾条件が非商用のため使わない。

- バス停留所データ（P11-v3.0）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P11-v3_0.html
- バスルートデータ（N07-2022）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N07-2022.html

洪水浸水想定区域データは「洪水浸水想定区域データ（河川単位）（A31a、2025年度）」を使用する。全国の洪水予報河川・水位周知河川およびその他河川の浸水想定区域のうち、想定最大規模（L2）の浸水区域ポリゴンを収録する（計画規模・浸水継続時間・家屋倒壊等氾濫想定区域は収録しない）。座標参照系は EPSG:6668（JGD2011）。

- 洪水浸水想定区域データ（河川単位）（A31a-2025）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A31a-2025.html

雨水出水（内水）浸水想定区域は「雨水出水（内水）浸水想定区域データ（A51、2025年度版）」を使用する。水防法に基づいて市町村等が設定した内水氾濫の浸水想定を、浸水深の区分ごとのポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾条件はオープンデータ（CC BY 4.0）で全国一律のため、都道府県による絞り込みは無い。配布は都道府県単位だが区域を設定するのは市町村等なので、収録の単位は市区町村になる。整備年度は市区町村ごとに異なる。

- 雨水出水（内水）浸水想定区域データ（A51-2025）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A51-2025.html

多段階浸水想定は「多段階浸水想定データ（A53、2025年度版）」を使用する。河川管理者が作成した多段階の浸水想定図を、降雨規模（1/10・1/30・1/50・1/100 と河川整備の計画規模 1/150 または 1/200）ごとに浸水深の区分のポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾条件はオープンデータ（CC BY 4.0）で全国一律のため、都道府県による絞り込みは無い。配布は地方整備局等（81 北海道開発局 〜 89 九州地方整備局）単位で、収録の単位は水系の対象区間になる。整備年度は対象区間ごとに異なる。

- 多段階浸水想定データ（A53-2025）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A53-2025.html

津波浸水想定は「津波浸水想定（A40、2024年度版と過年度版）」を使用する。津波防災地域づくり法に基づいて都道府県が設定した浸水想定を、浸水深の区分ごとのポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。利用条件は都道府県・整備年度ごとに確認する。収録するファイルの整備年度は2016〜2024年度。

- 津波浸水想定（A40-2024）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A40-2024.html
- 津波浸水想定（A40-2023）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A40-2023.html
- 津波浸水想定（A40-v2.1）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A40-v2_1.html

土砂災害警戒区域は「土砂災害警戒区域（A33、2025年度版）」を使用する。土砂災害防止法第7条に基づいて都道府県が指定した土砂災害警戒区域（イエローゾーン）・土砂災害特別警戒区域（レッドゾーン）を、急傾斜地の崩壊・土石流・地滑りという現象の種類ごとの区域ポリゴンとして収録する。データ基準日は2025年8月1日。座標参照系は EPSG:6668（JGD2011）。土砂災害警戒区域データは原典資料を作成した都道府県ごとに使用許諾条件が異なるため、配布ページで「オープンデータとしての利用可（商用利用可・再配信可）」とされた都道府県と、「条件付公開」のうち追加の利用条件が商用利用・再配信を制限しない県を収録する（京都府を除く46都道府県）。

- 土砂災害警戒区域（A33-2025）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A33-2025.html

急傾斜地崩壊危険区域は「急傾斜地崩壊危険区域（A47、2021年度）」を使用する。急傾斜地の崩壊による災害の防止に関する法律（急傾斜地法）第3条に基づいて都道府県知事が指定した区域を、区域ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。急傾斜地崩壊危険区域データは原典資料を作成した都道府県ごとに公開条件が異なるため、提供元がオープンデータ公開した都道府県と、再利用条件を確認した都府県のポリゴンを収録する。

- 急傾斜地崩壊危険区域（A47-2021）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A47-2021.html

地すべり防止区域は「地すべり防止区域（A46、2021年度）」を使用する。地すべり等防止法第3条に基づいて主務大臣が指定した区域を、区域ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。所管省庁が国土交通省・農林水産省農村振興局・林野庁の3つに分かれており、公開条件も都道府県 × 所管省庁ごとに異なるため、オープンデータ公開の79組と条件を確認した22組（計46都道府県）を収録する。

- 地すべり防止区域（A46-2021）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A46-2021.html

砂防指定地は「砂防指定地（A52、2023年度）」を使用する。砂防法第2条に基づいて国土交通大臣が指定した土地を、指定地ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾は CC BY 4.0 で都道府県ごとの絞り込みは要らないが、提供元が原典資料の提供を受けた24都道府県しか配布されていない。データの時点は都道府県ごとに違う（平成30年3月末〜令和5年6月末）。

- 砂防指定地（A52-2023）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A52-2023.html

災害危険区域は「災害危険区域（A48、2021年度）」を使用する。建築基準法第39条に基づいて地方公共団体が条例で指定した区域を、区域ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。指定するのは都道府県と市町村の両方で、公開条件も指定した地方公共団体ごとに異なるため、提供元の一覧でオープンデータ公開または再利用条件を確認できた団体が指定した区域を収録する（36都道府県・586市区町村）。

- 災害危険区域（A48-2021）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A48-2021.html

低位地帯は「低位地帯（G08、2015年度）」を使用する。国土地理院の数値標高モデル（5m・10m メッシュ）と航空レーザ測量の 2m・5m メッシュから抽出した 1ha 以上の凹地を、低位地帯ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾は商用可で、47都道府県すべてに配布がある。この地図の作成にあたっては、国土地理院長の承認を得て、同院発行の基盤地図情報（数値標高モデル）を使用している（承認番号 平27情使、第585号）。

- 低位地帯（G08-2015）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G08-2015.html

伝統的建造物群保存地区は「伝統的建造物群保存地区（A43、2018年度）」を使用する。市町村が決定した保存地区の範囲を、ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾は CC BY 4.0 で、全国版の zip が1つある。

- 伝統的建造物群保存地区（A43）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A43.html

大規模盛土造成地は「大規模盛土造成地（A54、2023年）」を使用する。市町村が造成前後の地形図を重ねて抽出した谷埋め型・腹付け型の大規模盛土造成地の概ねの範囲を、ポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾は CC BY 4.0 で、47都道府県すべてに配布がある。

- 大規模盛土造成地（A54-2023）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A54-2023.html

港湾間流通量・海上経路は「港湾間流通量・海上経路（S10a、2016年度）」を使用する。港湾調査年報に基づく港湾間の品種別流通量と、内航船舶の定期便の航路を収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾は商用可で、全国版の zip が1つある。同じ一覧の空港間流通量（S10b）は非商用なので収録しない。

- 港湾間流通量・海上経路（S10a-2016）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-S10a-2016.html

湖沼は「湖沼（W09、2005年）」を使用する。全国の湖沼と貯水池の範囲を数値地図25000（空間データ基盤）から取得し、湖沼名・行政区域コード・最大水深・水面標高を付けたポリゴンとして収録する。座標参照系は EPSG:4612（JGD2000）。使用許諾は商用可で、全国版の zip が1つある。この地図の作成にあたっては、国土地理院長の承認を得て、同院発行の数値地図25000（空間データ基盤）、数値地図25000（地名・公共施設）を使用している（承認番号 平27情使、第585号）。

- 湖沼（W09-2005）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-W09-2005.html

標高・傾斜度は「標高・傾斜度3次メッシュデータ（G04-a、2011年度）」を使用する。3次メッシュ（約 1km 四方）ごとの標高（平均・最高・最低）と傾斜角度・傾斜方向を収録する。標高は東日本大震災より前の基盤地図情報数値標高モデル（10m メッシュ）から、傾斜は 250m メッシュの標高から算出されている。座標参照系は EPSG:4612（JGD2000）。使用許諾は商用可で、1 次メッシュ単位の zip が 176 ある。この地図は、国土地理院長の承認を得て、同院発行の基盤地図情報を使用・複製したものである（承認番号 平成25情使、第590号・平成25情複、第581号）。

- 標高・傾斜度3次メッシュ（G04-a）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G04-a.html

三大都市圏計画区域は「三大都市圏計画区域（A03、2025年度版）」を使用する。首都圏整備法・中部圏開発整備法・近畿圏整備法に基づく政策区域を、行政区域（2025年版）の境界で切り分けたポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾はオープンデータ（CC BY 4.0）で、首都圏・中部圏・近畿圏の圏域ごとに zip が1つずつある。区域の範囲は概ねの位置を示すもので、不動産の重要事項説明等の手続に用いることは保証されない。

- 三大都市圏計画区域（A03-2025）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A03-2025.html

高潮浸水想定区域は「高潮浸水想定区域（A49、2024年度版）」を使用する。水防法に基づいて都道府県が設定した想定し得る最大規模の高潮による浸水想定を、浸水深の区分ごとのポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。都道府県・整備年度別に利用条件を確認し、商用利用・再配信が認められたファイルを収録する。整備年度は都道府県ごとに 2020〜2024年度と幅がある。

- 高潮浸水想定区域（A49-2024）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A49-2024.html

土地利用は「都市地域土地利用細分メッシュデータ（L03-b-u、第3.1版 / 令和3年度）」を使用する。3次メッシュを 1/10 に細分した 100m 四方の区画ごとに、地形図と衛星画像の判読による土地利用種別を収録する。整備範囲は都市地域に限られ、令和3年度版は北海道と東北北部が対象外。座標参照系は EPSG:6668（JGD2011）。

- 都市地域土地利用細分メッシュデータ（L03-b-u 第3.1版）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-L03-b-u-v3_1.html

農業地域は「農業地域データ（A12、2015年度）」を使用する。土地利用基本計画に基づく農業地域と農用地区域を、ポリゴンとして収録する。座標参照系は EPSG:4612（JGD2000）。使用許諾は CC BY 4.0（一部制限）で、岡山県のみ非商用のため、岡山県を除く 46 都道府県を収録する。

- 農業地域データ（A12）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A12.html

国有林野は「国有林野データ（A45、2019年度）」を使用する。林野庁の国有林 GIS の小班区画（2018年4月1日時点）を、属性付きのポリゴンとして収録する。座標参照系は EPSG:6668（JGD2011）。使用許諾は CC BY 4.0 で、47都道府県すべてに配布がある。

- 国有林野データ（A45）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A45.html

福祉施設データは国土数値情報の P14（2023年度・2021年度）を使用しています。2023年度の対象地域を取り込み、他の地域では2021年度の原典から公開可・商用利用可と確認した範囲を補っています。座標参照系は EPSG:6668（JGD2011）です。

- [福祉施設データ（P14、2023年度・2021年度）](https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P14-2023.html)

市町村役場等及び公的集会施設は「市町村役場等及び公的集会施設データ（P05、2022年（令和4年）版）」を使用する。全国の市役所・区役所・町役場・村役場とその支所・出張所・連絡所、市区町村が主体的に設置・管理・運営する公民館・集会所等の位置・名称・所在地・施設分類を収録する。全国版の zip は都道府県別の zip を束ねた入れ子構造のため、内側の zip から取り出した47都道府県分を統合する。座標参照系は EPSG:6668（JGD2011）。同種のデータに「市区町村役場データ（P34、2014年版）」があるが、使用許諾条件が非商用のため使わない。

- 市町村役場等及び公的集会施設データ（P05-2022）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-P05-2022.html

用途地域データは「用途地域データ（A29、第2.1版 / 令和元年度）」を使用する。都市計画法に基づく用途地域のポリゴンと、指定建ぺい率・容積率を収録する。座標参照系は EPSG:6668（JGD2011）。用途地域データは原典資料を作成した市区町村ごとに公開条件が異なるため、提供元が配布する「公開に関する利用条件」で「オープンデータ公開可」とされた市区町村のみを収録する。

- 用途地域データ（A29-v2.1）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A29-v2_1.html

通学区域は「小学校区データ（A27、2023年度）」と「中学校区データ（A32、2023年度）」を使用する。市区町村の教育委員会等が指定する公立小・中学校ごとの通学区域ポリゴンと、文部科学省の学校コード・学校名・所在地を収録する。座標参照系は EPSG:6668（JGD2011）。通学区域データは原典資料を作成した市区町村ごとに公開条件が異なるため、提供元が配布する「公開に関する利用条件」で利用条件が「オープンデータ公開」とされた市区町村のみを収録する。

- 小学校区データ（A27-2023）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A27-2023.html
- 中学校区データ（A32-2023）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A32-2023.html

過疎地域は「過疎地域データ（A17、2017年（平成29年）版）」を使用する。過疎地域自立促進特別措置法に基づき公示された市町村・旧市町村の区域を収録する。区域は原典が総務省自治行政局の過疎指定地域一覧に載る市町村名から行政区域データのポリゴンを抽出したもの。座標参照系は EPSG:6668（JGD2011）。

- 過疎地域データ（A17-2017）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A17-2017.html

特殊土壌地帯は「特殊土壌地帯データ（A23、2016年（平成28年）版）」、特定農山村地域は「特定農山村地域データ（A25、2016年（平成28年）版）」を使用する。どちらも法律に基づいて指定された市町村・旧市町村の区域を、行政区域データのポリゴンから抽出したもの。座標参照系は EPSG:6668（JGD2011）。

- 特殊土壌地帯データ（A23-2016）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A23-2016.html
- 特定農山村地域データ（A25-2016）: https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-A25-2016.html

政令指定都市の区から市へのコード対応には、デジタル庁「アドレス・ベース・レジストリ（市区町村マスタデータ）」を加工して利用する。

- アドレス・ベース・レジストリ: https://dataset.address-br.digital.go.jp/

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
