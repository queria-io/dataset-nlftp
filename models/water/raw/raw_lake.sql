{{ config(materialized='table', tags=['lake']) }}

-- source_path は source_file の paths と突き合わせる
SELECT * EXCLUDE (filename), filename AS source_path
FROM read_parquet('data/lake/parquet/*.parquet', union_by_name=true, filename=true)
