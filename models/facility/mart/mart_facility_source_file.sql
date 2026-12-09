{{ config(materialized='table') }}

{{ source_file_mart('stg_facility_source_file') }}
