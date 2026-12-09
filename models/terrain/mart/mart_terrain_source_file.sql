{{ config(materialized='table', tags=['terrain']) }}

{{ source_file_mart('stg_terrain_source_file') }}
