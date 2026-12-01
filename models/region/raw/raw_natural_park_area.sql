{{ config(materialized='table') }}

SELECT * FROM read_parquet('data/natural_park/parquet/*.parquet', union_by_name=true)
