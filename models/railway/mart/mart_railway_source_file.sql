{{ config(materialized='table') }}

{{ source_file_mart('stg_railway_source_file') }}
