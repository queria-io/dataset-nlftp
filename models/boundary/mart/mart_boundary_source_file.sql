{{ config(materialized='table') }}

{{ source_file_mart('stg_boundary_source_file') }}
