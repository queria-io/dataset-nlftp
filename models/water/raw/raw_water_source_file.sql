{{ config(materialized='table', tags=['lake']) }}

{{ source_file_raw(['lake']) }}
