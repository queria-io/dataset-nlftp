{#
  自然公園地域データ（A10）のコード値を名称に変換するマクロ。

    - 層番号（LAYER_NO）: 11=自然公園地域（公園の区域全体）、12=特別地域、
      13=特別保護地区。特別保護地区は特別地域の内側、特別地域は公園区域の内側にある
#}
{% macro natural_park_zone_name(col) %}
  CASE {{ col }}
    WHEN 11 THEN '自然公園地域'
    WHEN 12 THEN '特別地域'
    WHEN 13 THEN '特別保護地区'
  END
{% endmacro %}
