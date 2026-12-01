SELECT
    prefecture_code,
    layer_number,
    TRY_CAST(fiscal_year AS INTEGER) AS data_year,
    -- 面だけを取り出して型を揃える（ST_MakeValid が線分や点を含む
    -- GEOMETRYCOLLECTION を返すことがある）
    ST_CollectionExtract(ST_MakeValid(ST_GeomFromWKB(geom)), 3) AS geometry
FROM {{ ref('raw_natural_park_area') }}
WHERE geom IS NOT NULL
