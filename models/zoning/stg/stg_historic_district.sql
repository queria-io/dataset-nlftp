{{ config(tags=['historic_district']) }}

SELECT
    municipality_code,
    municipality_name,
    district_name,
    designation_code,
    address,
    -- 種別は 1 地区だけ空（県指定の地区）
    NULLIF(district_type, '') AS district_type,
    strptime(selected_date, '%Y%m%d')::DATE AS selected_date,
    area_ha,
    NULLIF(heritage_url, '') AS heritage_url,
    ST_MakeValid(ST_GeomFromWKB(geom)) AS geometry
FROM {{ ref('raw_historic_district') }}
WHERE geom IS NOT NULL
