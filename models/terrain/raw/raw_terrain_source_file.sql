{{ config(materialized='table', tags=['terrain']) }}

{{ source_file_raw(['terrain']) }}
