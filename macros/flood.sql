{#
  洪水浸水想定区域データ（A31a）のコード値を名称に変換するマクロ。

    - 浸水深ランク（A31a_205）: 浸水深の区分コード（1〜6）
    - 浸水継続時間ランク（A31a_305）: 浸水継続時間の区分コード（1〜7）
    - 危険区域区分（A31a_405）: 家屋倒壊等氾濫想定区域の区分コード（1〜2）
#}
{% macro flood_depth_label(col) %}
  CASE {{ col }}
    WHEN 1 THEN '0.5m未満'
    WHEN 2 THEN '0.5m以上3m未満'
    WHEN 3 THEN '3m以上5m未満'
    WHEN 4 THEN '5m以上10m未満'
    WHEN 5 THEN '10m以上20m未満'
    WHEN 6 THEN '20m以上'
  END
{% endmacro %}

{% macro flood_duration_label(col) %}
  CASE {{ col }}
    WHEN 1 THEN '12時間未満'
    WHEN 2 THEN '12時間以上24時間未満'
    WHEN 3 THEN '24時間以上72時間未満'
    WHEN 4 THEN '72時間以上168時間未満'
    WHEN 5 THEN '168時間以上336時間未満'
    WHEN 6 THEN '336時間以上672時間未満'
    WHEN 7 THEN '672時間以上'
  END
{% endmacro %}

{% macro flood_hazard_class_label(col) %}
  CASE {{ col }}
    WHEN 1 THEN '氾濫流'
    WHEN 2 THEN '河岸侵食'
  END
{% endmacro %}
