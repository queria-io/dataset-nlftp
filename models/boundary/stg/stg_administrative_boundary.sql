SELECT
    N03_007 AS city_code,
    LEFT(N03_007, 2) AS prefecture_code,
    N03_001 AS prefecture,
    N03_002 AS subprefecture_name,
    N03_003 AS county,
    N03_004 AS city_and_county,
    N03_005 AS ward,
    ST_MakeValid(geom) AS geometry,
    source_path
FROM {{ ref('raw_administrative_boundary') }}
WHERE geom IS NOT NULL
  AND N03_004 != '所属未定地'
