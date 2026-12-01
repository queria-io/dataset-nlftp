{{ config(materialized='table') }}

{{ source_file_raw(['medical', 'school', 'welfare', 'public_facility']) }}
