{{ config(materialized='table') }}

{{ source_file_mart('stg_transit_source_file') }}
