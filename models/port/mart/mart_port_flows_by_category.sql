{{ config(materialized='table') }}

SELECT
    flow_id,
    category_code,
    category_name,
    tons
FROM {{ ref('stg_port_flow_category') }}
ORDER BY flow_id, category_code
