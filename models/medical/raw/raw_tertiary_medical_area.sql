{{ config(tags=['medical_area']) }}

SELECT * FROM read_parquet('data/medical_area/tertiary/*.parquet', union_by_name=true)
