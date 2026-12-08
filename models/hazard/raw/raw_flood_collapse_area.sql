{{ config(materialized='table', tags=['flood']) }}

SELECT * FROM read_parquet('data/flood/collapse/*.parquet', union_by_name=true)
