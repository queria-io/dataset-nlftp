{{ config(tags=['tsunami']) }}

SELECT * FROM read_parquet('data/tsunami/license.parquet')
