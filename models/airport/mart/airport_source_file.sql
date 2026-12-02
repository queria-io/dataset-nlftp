{{ config(materialized='table', alias='source_file') }}

{{ source_file_mart('stg_airport_source_file') }}
