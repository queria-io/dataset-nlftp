{{ config(materialized='table', alias='source_file') }}

{{ source_file_mart('stg_boundary_source_file') }}
