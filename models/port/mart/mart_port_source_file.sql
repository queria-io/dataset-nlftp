{{ config(materialized='table') }}

{{ source_file_mart('stg_port_source_file') }}
