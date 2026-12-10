{{ config(tags=['isj']) }}

-- 列名を英字にし、座標を数値にする。市区町村コードは 5 桁（チェックディジット無し）
SELECT
    "都道府県コード" AS prefecture_code,
    "都道府県名" AS prefecture,
    "市区町村コード" AS city_code,
    "市区町村名" AS city_and_county,
    "大字町丁目コード" AS larger_section_town_and_chome_code,
    "大字町丁目名" AS larger_section_town_and_chome,
    CAST("緯度" AS DOUBLE) AS latitude,
    CAST("経度" AS DOUBLE) AS longitude,
    "原典資料コード" AS source_material_code,
    "大字・字・丁目区分コード" AS larger_section_town_and_chome_class_code,
    source_file
FROM {{ ref('raw_oaza') }}
