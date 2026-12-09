-- 年によって N03 の名称の持ち方が違う。
--   v2（N03_005 あり）: N03_003=郡、N03_004=市区町村（政令指定都市は市）、N03_005=政令指定都市の区
--   v1（N03_005 なし）: N03_003=郡・政令指定都市・支庁のどれか、N03_004=市区町村（政令指定都市は区）。
--     東京都の特別区は N03_003 だけに入る年がある
-- どちらも county・city_and_county・ward にそろえる
WITH named AS (
    SELECT
        *,
        layout = 'v1' AND n03_003 LIKE '%郡' AS v1_county,
        layout = 'v1' AND n03_003 LIKE '%市' AND n03_004 IS NOT NULL AS v1_designated_ward
    FROM {{ ref('raw_administrative_boundary_history') }}
    WHERE geom IS NOT NULL
)

SELECT
    year,
    lg_code AS city_code,
    LEFT(lg_code, 2) AS prefecture_code,
    n03_001 AS prefecture,
    CASE WHEN layout = 'v2' OR v1_county THEN n03_003 END AS county,
    CASE
        WHEN layout = 'v2' OR v1_county THEN n03_004
        WHEN v1_designated_ward THEN n03_003
        ELSE COALESCE(n03_004, n03_003)
    END AS city_and_county,
    CASE
        WHEN layout = 'v2' THEN n03_005
        -- 2023 年の版は区の名前に市の名前が付く（札幌市中央区）。他の年にそろえて区の名前だけにする
        WHEN v1_designated_ward AND starts_with(n03_004, n03_003) THEN SUBSTR(n03_004, LENGTH(n03_003) + 1)
        WHEN v1_designated_ward THEN n03_004
    END AS ward,
    ST_MakeValid(ST_GeomFromWKB(geom)) AS geometry,
    source_url,
    source_sha256
FROM named
