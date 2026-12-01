{#
  名前と所在する市区町村のコード（と住所）から作る行の ID。値をつないだ文字列の SHA-256 の先頭 16 文字。
  同じ値の行は同じ ID になる（バス停の上り下り、同じ所在地の複数の福祉サービスなど）。
  名前・コード・住所のどれかが変われば別の ID になる。コードが NULL の行は ID も NULL にする。
#}
{% macro row_id(code, parts) %}
CASE WHEN {{ code }} IS NOT NULL THEN
    left(sha256(concat_ws(chr(31), {{ code }}{% for p in parts %}, coalesce({{ p }}, ''){% endfor %})), 16)
END
{% endmacro %}

{#
  ポイントを含む市区町村（政令市は区）の行政区域コード。境界上で 2 つ以上の市区町村に当たる点と、
  どの市区町村にも含まれない点（海上など）は NULL にする。rows は行ごとに一意な row_key と geometry を持つ関係。
#}
{% macro locate_lg_code(rows) %}
SELECT
    r.row_key,
    CASE WHEN count(DISTINCT b.lg_code) = 1 THEN any_value(b.lg_code) END AS lg_code
FROM {{ rows }} AS r
JOIN {{ ref('stg_administrative_boundary') }} AS b ON ST_Intersects(b.geometry, r.geometry)
GROUP BY r.row_key
{% endmacro %}
