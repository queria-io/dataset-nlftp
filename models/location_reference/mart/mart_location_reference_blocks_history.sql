-- 平成22年度（10.0a）から今の版までの街区レベル位置参照情報を、名前と番号
-- （都道府県名・市区町村名・大字・丁目名・小字・通称名・街区符号・地番）ごとに 1 行にする。
-- 点は最後に載った版の点。同じ名前と番号でも版ごとに座標がわずかにずれる行が多いので、
-- 点の違いでは行を分けない。
--
-- 過去の版は変わらないので、毎回は読まない。Sync のたびに今の版だけを名前と番号で merge する。
-- - 今の版にもある名前と番号: 最後に載った版と点を今の版で上書きする（行は増えない）
-- - 今の版で初めて現れた名前と番号: 行を追加する
-- - 今の版に無い名前と番号: そのまま残す
-- 過去の版（2.6 億行）を読むのは、表が無いときと --full-refresh のときだけ。
-- そのときはスレッドごとに集約の表を持つと一時ファイルが 20GB を超えるので、1 スレッドで作る
-- （merge で今の版だけを読むときはスレッドを絞らない）
--
-- 名前と番号の列は空 (NULL) の行があり、= では一致しない（一致しないと merge のたびに
-- 同じ名前と番号の行が増える）。prefecture は valid で NULL を除いているので
-- unique_key に置き、残りの列は IS NOT DISTINCT FROM で突き合わせる
{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key=['prefecture'],
    incremental_predicates=[
        "DBT_INTERNAL_SOURCE.city_and_county IS NOT DISTINCT FROM DBT_INTERNAL_DEST.city_and_county",
        "DBT_INTERNAL_SOURCE.larger_section_town_and_chome IS NOT DISTINCT FROM DBT_INTERNAL_DEST.larger_section_town_and_chome",
        "DBT_INTERNAL_SOURCE.small_administrative_unit IS NOT DISTINCT FROM DBT_INTERNAL_DEST.small_administrative_unit",
        "DBT_INTERNAL_SOURCE.block_number IS NOT DISTINCT FROM DBT_INTERNAL_DEST.block_number",
    ],
    merge_exclude_columns=['first_edition_year'],
    tags=['isj'],
    pre_hook="{% if not is_incremental() %}SET threads = 1{% endif %}",
    post_hook="RESET threads",
) }}

WITH editions AS (
    SELECT * FROM {{ ref('stg_block_edition') }}
    {% if not is_incremental() %}
    UNION ALL BY NAME
    SELECT * FROM {{ source('isj_files', 'block_history') }}
    {% endif %}
),
rows AS (
    SELECT
        regexp_replace("都道府県名", '[0-9]+$', '') AS prefecture,
        "市区町村名" AS city_and_county,
        "大字・丁目名" AS larger_section_town_and_chome,
        NULLIF("小字・通称名", '') AS small_administrative_unit,
        "街区符号・地番" AS block_number,
        "住居表示フラグ" = '1' AS is_residential_address,
        "代表フラグ" = '1' AS is_representative,
        CAST("緯度" AS DOUBLE) AS latitude,
        CAST("経度" AS DOUBLE) AS longitude,
        -- 版の年はファイル名の年（10.0a は <都道府県コード>_2011.csv）
        CAST(regexp_extract(source_file, '_([0-9]{4})\.[cC][sS][vV]$', 1) AS INTEGER) AS edition_year
    FROM editions
    -- 履歴フラグの 3 は削除された街区符号・地番。blocks と同じく除く
    WHERE "更新前履歴フラグ" IS DISTINCT FROM '3'
        AND "更新後履歴フラグ" IS DISTINCT FROM '3'
),
-- 原典には列が崩れた行がある（17.0a の北海道・秋田県で名前が空の 7 行、大阪府で
-- 都道府県名が「大阪市」の 39 行）。都道府県名が都道府県でない行は使わない
valid AS (
    SELECT * FROM rows
    WHERE prefecture IN (SELECT pref FROM {{ ref('stg_mt_city') }})
        -- CP932 として読めなかったバイトは U+FFFD にして取り込んでいる（pipelines/isj.py）。
        -- 名前に残すとその版だけの別の名前と番号になり、今の版から消えた住所に見えるので使わない
        AND NOT contains(
            concat_ws('|', city_and_county, larger_section_town_and_chome, small_administrative_unit, block_number), chr(65533)
        )
),
merged AS (
    SELECT
        prefecture,
        city_and_county,
        larger_section_town_and_chome,
        small_administrative_unit,
        block_number,
        min(edition_year) AS first_edition_year,
        max(edition_year) AS last_edition_year,
        -- 最後に載った版の点。同じ版で複数の地点に分かれるときは代表フラグの行
        arg_max(
            {'latitude': latitude, 'longitude': longitude, 'is_residential_address': is_residential_address},
            -- 代表フラグでも決まらないときに、ビルドごとに点が変わらないよう座標で決める
            (edition_year, is_representative, latitude, longitude)
        ) AS last
    FROM valid
    GROUP BY ALL
),
-- blocks と同じ規則で、今の市区町村名に一致する行にだけ local_government_code を付ける
cities AS (
{{ isj_city_names() }}
)
SELECT
    c.lg_code AS local_government_code,
    m.prefecture,
    m.city_and_county,
    m.larger_section_town_and_chome,
    m.small_administrative_unit,
    m.block_number,
    m.first_edition_year,
    m.last_edition_year,
    m.last.is_residential_address AS is_residential_address,
    m.last.latitude AS latitude,
    m.last.longitude AS longitude,
    ST_Point(m.last.longitude, m.last.latitude) AS geometry
FROM merged m
LEFT JOIN cities c ON c.pref = m.prefecture AND c.name = m.city_and_county
{% if not is_incremental() %}
ORDER BY c.lg_code, m.larger_section_town_and_chome, m.small_administrative_unit, m.block_number
{% endif %}
