-- 指定は 2 種の固定コードで、原典に無いコードが現れると名称が NULL の
-- まま公開されてしまう。コードが全て名称に変換できていることを検査する。
SELECT designation_code, count(*) AS district_count
FROM {{ ref('mart_zoning_historic_districts') }}
WHERE designation IS NULL
GROUP BY designation_code
