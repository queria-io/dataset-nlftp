{{ config(materialized='table', tags=['historic_district']) }}

SELECT * FROM read_parquet('data/historic_district/parquet/*.parquet', union_by_name=true)
