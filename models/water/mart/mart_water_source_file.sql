{{ config(materialized='table', tags=['lake']) }}

{{ source_file_mart('stg_water_source_file') }}
