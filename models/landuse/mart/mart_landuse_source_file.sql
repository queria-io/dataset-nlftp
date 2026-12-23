{{ config(materialized='table', tags=['national_forest']) }}

{{ source_file_mart('stg_landuse_source_file') }}
