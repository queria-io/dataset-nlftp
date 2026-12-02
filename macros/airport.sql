{#
  空港データ（C28）のコード値を名称に変換するマクロ。
    - 空港種別コード（C28_003）: InstallAirPortCd
    - 設置者・管理者コード（C28_006 / C28_007）: InstallAdminCd
    - 定期便コード（C28_011）: RegularFlightCd
#}
{% macro airport_class_name(col) %}
  CASE {{ col }}
    WHEN 1 THEN '拠点空港（会社管理）'
    WHEN 2 THEN '拠点空港（国管理空港）'
    WHEN 3 THEN '拠点空港（特定地方管理空港）'
    WHEN 4 THEN '地方管理空港'
    WHEN 5 THEN 'その他の空港'
    WHEN 6 THEN '共用空港'
  END
{% endmacro %}

{% macro airport_admin_name(col) %}
  CASE {{ col }}
    WHEN 1 THEN '国土交通大臣'
    WHEN 2 THEN '防衛大臣'
    WHEN 3 THEN '米軍'
    WHEN 4 THEN '株式会社'
    WHEN 5 THEN '都道府県'
    WHEN 6 THEN '市町村'
    WHEN 7 THEN '運輸大臣'
    WHEN 8 THEN '防衛庁長官'
    WHEN 9 THEN '公団'
  END
{% endmacro %}

{% macro airport_regular_flight_name(col) %}
  CASE {{ col }}
    WHEN 1 THEN 'ジェット定期便が就航'
    WHEN 2 THEN 'プロペラ定期便が就航'
    WHEN 3 THEN '定期便が就航していない'
  END
{% endmacro %}
