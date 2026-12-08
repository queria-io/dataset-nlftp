{{ config(materialized='table', tags=['flood']) }}

SELECT * FROM read_parquet('data/flood/duration/*.parquet', union_by_name=true)
