-- 空港の C28_103 / C28_104 に、調査内容の ID（「#」付き・カンマ区切り）が分けて入っている。
-- 同じ空港の部品は同じ調査内容を持つので DISTINCT で 1 つにする
WITH links AS (
    SELECT DISTINCT
        ltrim(C28_101, '#') AS airport_id,
        ltrim(unnest(string_split(concat_ws(',', C28_103, C28_104), ',')), '#') AS survey_id
    FROM {{ ref('raw_airport') }}
)

SELECT
    l.airport_id,
    CAST(s.C28_014 AS INTEGER) AS year,
    CAST(s.C28_015 AS INTEGER) AS landings_per_day,
    CAST(s.C28_016 AS INTEGER) AS passengers_per_day
FROM links AS l
INNER JOIN {{ ref('raw_airport_survey') }} AS s ON s.C28_000 = l.survey_id
