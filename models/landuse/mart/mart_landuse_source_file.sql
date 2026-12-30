{{ config(materialized='table', tags=['national_forest', 'agricultural_area']) }}

{{ source_file_mart('stg_landuse_source_file') }}
