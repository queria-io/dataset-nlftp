{{ config(materialized='table', alias='source_file') }}

{{ source_file_mart('stg_railway_source_file') }}
