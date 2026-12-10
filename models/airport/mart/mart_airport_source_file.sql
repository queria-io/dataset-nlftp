{{ config(materialized='table') }}

{{ source_file_mart('stg_airport_source_file') }}
