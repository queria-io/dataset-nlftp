{{ config(materialized='table') }}

SELECT * FROM ST_Read('data/airport/C28-21_AirportReferencePoint.shp')
