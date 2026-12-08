{{ config(materialized='table', alias='source_file', tags=['terrain']) }}

{{ source_file_mart('stg_terrain_source_file') }}
