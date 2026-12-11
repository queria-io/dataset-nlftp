{{ config(tags=['landslide_prevention']) }}

SELECT
    zones.prefecture_code,
    NULLIF(municipality_code, '') AS city_code,
    NULLIF(municipality_name, '') AS city_and_county,
    NULLIF(zone_name, '') AS zone_name,
    NULLIF(address, '') AS address,
    -- 告示年月日の不明は 9999/1/1 で入っているので日付には残さない
    NULLIF(notice_date, DATE '9999-01-01') AS notice_date,
    NULLIF(notice_number, '') AS notice_number,
    -- 指定面積の未記載は 0 で入っている（面積 0 の区域は存在しない）
    NULLIF(designated_area_ha, 0) AS designated_area_ha,
    competent_agency_code,
    -- 自己交差のあるポリゴンを ST_MakeValid で直すと GEOMETRYCOLLECTION になる
    -- ことがある（面だけが入っていて面積は変わらない）。面として扱えるように
    -- 面の要素だけを取り出す
    CASE
        WHEN ST_GeometryType(ST_MakeValid(ST_GeomFromWKB(geom)))
            = 'GEOMETRYCOLLECTION'
        THEN ST_CollectionExtract(ST_MakeValid(ST_GeomFromWKB(geom)), 3)
        ELSE ST_MakeValid(ST_GeomFromWKB(geom))
    END AS geometry
FROM {{ ref('raw_landslide_prevention_zone') }} AS zones
SEMI JOIN {{ ref('raw_landslide_prevention_terms') }} AS terms
    ON zones.prefecture_code = terms.prefecture_code
    AND {{ landslide_prevention_agency_name('zones.competent_agency_code') }} = terms.agency_name
    AND terms.redistribution_allowed
WHERE geom IS NOT NULL
