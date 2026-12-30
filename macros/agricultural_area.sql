{#
  農業地域データ（A12）のコード値を名称に変換するマクロ。

    - 層番号（LAYER_NO）: 5=農業地域（区域全体）、6=農用地区域（農業地域の細区分）
#}
{% macro agricultural_area_zone_name(col) %}
  CASE {{ col }}
    WHEN 5 THEN '農業地域'
    WHEN 6 THEN '農用地区域'
  END
{% endmacro %}
