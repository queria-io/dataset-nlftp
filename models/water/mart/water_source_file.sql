{{ config(materialized='table', alias='source_file', tags=['lake']) }}

{{ source_file_mart('stg_water_source_file') }}
