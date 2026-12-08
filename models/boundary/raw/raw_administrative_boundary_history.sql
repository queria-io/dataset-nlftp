{{ config(materialized='table', tags=['n03_history']) }}

-- 過去年の行政区域データを、年ごと・市区町村ごとにまとめた Parquet
-- （pipelines/administrative_boundary_history.py が作る）。
-- source_url・source_sha256 は取得した zip の URL と SHA-256
SELECT * FROM read_parquet('data/administrative_boundary_history/*.parquet', union_by_name=true)
