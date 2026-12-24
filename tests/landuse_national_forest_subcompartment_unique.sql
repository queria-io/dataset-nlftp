-- 原典は同じ小班を複数の行に分け、小班全体の面積と材積を各行に繰り返す。まとめ損ねると
-- 合計が重複するので、属性のある行で小班 ID が一意であることを確かめる。同じ小班の行で
-- 属性が食い違ったときと、2 つの都道府県のファイルに入ったときも、ここで見つかる。
-- 属性の無い区画は面積が NULL で合計に影響しないので、分けて数える（原典には、属性のある
-- 小班と同じ ID を持つ、属性の無い離れた区画が 1 つある）。
SELECT subcompartment_id, area_ha IS NULL AS has_no_attributes, count(*) AS row_count
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
GROUP BY ALL
HAVING count(*) > 1
