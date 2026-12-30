{{ config(tags=['agricultural_area']) }}

SELECT
    prefecture_code,
    layer_number,
    -- 原典は年度の無いポリゴンに空文字か 0 を入れている
    NULLIF(TRY_CAST(fiscal_year AS INTEGER), 0) AS fiscal_year,
    -- 面だけを取り出して型を揃える（ST_MakeValid が線分や点を含む
    -- GEOMETRYCOLLECTION を返すことがある）
    ST_CollectionExtract(ST_MakeValid(ST_GeomFromWKB(geom)), 3) AS geometry,
    source_path
FROM {{ ref('raw_agricultural_area') }}
WHERE geom IS NOT NULL
