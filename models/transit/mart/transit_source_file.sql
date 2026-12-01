{{ config(materialized='table', alias='source_file') }}

{{ source_file_mart('stg_transit_source_file') }}
