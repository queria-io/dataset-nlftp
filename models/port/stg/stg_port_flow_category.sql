-- 中分類（81 品種）の流通量を行に展開する。流通量が 0 の品種は行にしない
WITH unpivoted AS (
    UNPIVOT (SELECT OGC_FID, * EXCLUDE (OGC_FID) FROM {{ ref('raw_port_between') }})
    ON COLUMNS('^S10a_(02[7-9]|0[3-9][0-9]|10[0-7])$')
    INTO NAME source_column VALUE tons
)
SELECT
    u.OGC_FID AS flow_id,
    c.category_code,
    c.category_name,
    u.tons
FROM unpivoted AS u
INNER JOIN ({{ port_categories() }}) AS c USING (source_column)
WHERE u.tons > 0
