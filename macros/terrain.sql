{#
  標高・傾斜度3次メッシュデータ（G04-a）のコード値を名称に変換するマクロ。

    - 傾斜方向（G04a_007 / G04a_009）: 0 方向なし、1〜8 が北から時計回りの 8 方位
#}
{% macro terrain_slope_direction_name(col) %}
  CASE {{ col }}
    WHEN '0' THEN '方向なし'
    WHEN '1' THEN '北'
    WHEN '2' THEN '北東'
    WHEN '3' THEN '東'
    WHEN '4' THEN '東南'
    WHEN '5' THEN '南'
    WHEN '6' THEN '南西'
    WHEN '7' THEN '西'
    WHEN '8' THEN '北西'
  END
{% endmacro %}
