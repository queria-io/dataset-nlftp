{{ config(materialized='table', alias='source_file') }}

{{ source_file_mart('stg_facility_source_file') }}
