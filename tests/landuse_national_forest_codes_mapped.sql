-- コードリストに無い値は原典の略称のまま公開される。森林管理局・森林管理署・林種の細分・
-- 機能類型・保安林・緑の回廊がすべて正式な名称に変換できていることを検査する。
SELECT 'regional_office' AS item, regional_office AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(regional_office, '森林管理局$')
GROUP BY regional_office
UNION ALL
SELECT 'district_office' AS item, district_office AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(district_office, '(森林管理署|支署|事務所)$')
GROUP BY district_office
UNION ALL
SELECT 'stand_type' AS item, stand_type AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(stand_type, '^(単層林|複層林|育成天然林|天然生林|竹林|人工林伐採跡地|天然林伐採跡地|未立木地|改植予定地)')
GROUP BY stand_type
UNION ALL
SELECT 'function_type' AS item, function_type AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(function_type, 'タイプ')
GROUP BY function_type
UNION ALL
SELECT 'protection_forest_1' AS item, protection_forest_1 AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(protection_forest_1, '保安林(見込み地)?$')
GROUP BY protection_forest_1
UNION ALL
SELECT 'protection_forest_2' AS item, protection_forest_2 AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(protection_forest_2, '保安林(見込み地)?$')
GROUP BY protection_forest_2
UNION ALL
SELECT 'protection_forest_3' AS item, protection_forest_3 AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(protection_forest_3, '保安林(見込み地)?$')
GROUP BY protection_forest_3
UNION ALL
SELECT 'protection_forest_4' AS item, protection_forest_4 AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(protection_forest_4, '保安林(見込み地)?$')
GROUP BY protection_forest_4
UNION ALL
SELECT 'green_corridor' AS item, green_corridor AS name, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE NOT regexp_matches(green_corridor, '緑の回廊')
GROUP BY green_corridor
