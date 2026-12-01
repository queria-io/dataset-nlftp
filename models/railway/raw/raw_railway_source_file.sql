{{ config(materialized='table') }}

{{ source_file_raw(['railway']) }}
