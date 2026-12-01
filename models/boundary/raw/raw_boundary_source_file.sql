{{ config(materialized='table') }}

{{ source_file_raw(['administrative_boundary']) }}
