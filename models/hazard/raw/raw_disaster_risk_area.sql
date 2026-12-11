{{ config(tags=['disaster_risk_area']) }}

SELECT * FROM read_parquet('data/disaster_risk_area/parquet_reusable/*.parquet', union_by_name=true)
