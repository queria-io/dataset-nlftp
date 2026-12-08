-- 取り込む年（2015〜2025）がそろっていて、どの年も市区町村が 1,800 以上あることを検査する。
WITH expected AS (SELECT unnest(range(2015, 2026)) AS year)
SELECT e.year, count(m.lg_code) AS row_count
FROM expected AS e
LEFT JOIN {{ ref('municipality_history') }} AS m USING (year)
GROUP BY e.year
HAVING count(m.lg_code) < 1800
