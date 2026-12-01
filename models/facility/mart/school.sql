{{ config(materialized='table') }}

-- 学校の代表点（ポイント）
SELECT
    admin_code,
    school_code,
    school_class_code,
    school_class,
    school_name,
    address,
    administrator_code,
    administrator,
    school_status_code,
    school_status,
    geometry,
    sf.sha256 AS source_sha256
FROM {{ ref('stg_school') }} AS t
LEFT JOIN {{ ref('stg_facility_source_file') }} AS sf ON list_contains(sf.paths, t.source_path)
