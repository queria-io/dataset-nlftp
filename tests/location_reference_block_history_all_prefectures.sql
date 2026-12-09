-- blocks と同じく、47 都道府県が揃っていることを検査する
SELECT count(DISTINCT prefecture) AS prefecture_count
FROM {{ ref('mart_location_reference_blocks_history') }}
HAVING count(DISTINCT prefecture) <> 47
