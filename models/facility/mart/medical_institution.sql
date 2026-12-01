{{ config(materialized='table') }}

-- 医療機関の代表点（ポイント）
-- row_key で located と結び直すので、番号を 1 回だけ振るよう MATERIALIZED にする
WITH institutions AS MATERIALIZED (
    SELECT row_number() OVER () AS row_key, *
    FROM {{ ref('stg_medical_institution') }}
),

located AS (
    {{ locate_lg_code('institutions') }}
)

SELECT
    {{ row_id('l.lg_code', ['t.institution_name', 't.address']) }} AS medical_institution_id,
    l.lg_code,
    t.medical_class_code,
    t.medical_class,
    t.institution_name,
    t.address,
    t.departments,
    t.establisher_type_code,
    t.establisher_type,
    t.bed_count,
    t.emergency_hospital,
    t.disaster_base_hospital,
    t.geometry,
    sf.sha256 AS source_sha256
FROM institutions AS t
LEFT JOIN located AS l ON t.row_key = l.row_key
LEFT JOIN {{ ref('stg_facility_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
