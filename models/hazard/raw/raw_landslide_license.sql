{{ config(tags=['landslide']) }}

SELECT * FROM read_parquet('data/landslide/license.parquet')
