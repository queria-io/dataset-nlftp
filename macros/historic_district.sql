{#
  伝統的建造物群保存地区データ（A43）のコード値を名称に変換するマクロ。

    - 指定（A43_005）: 保存地区を決定した主体（コードリスト 1：国指定 2：県指定）
#}
{% macro historic_district_designation_name(col) %}
  CASE {{ col }}
    WHEN '1' THEN '国指定'
    WHEN '2' THEN '県指定'
  END
{% endmacro %}
