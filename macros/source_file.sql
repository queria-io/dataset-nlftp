{# 取得したファイルの記録 (data/<フォルダ>/source_file.parquet、pipelines/source_file.py が書く)。取得したままの形 #}
{% macro source_file_raw(dirs) %}
SELECT * FROM read_parquet([
    {%- for d in dirs %}'data/{{ d }}/source_file.parquet'{% if not loop.last %}, {% endif %}{% endfor -%}
])
{% endmacro %}

{# 取得したファイルの記録を型付けする。paths はそのファイルから作った手元のファイルで、各テーブルの行の source_path と突き合わせる #}
{% macro source_file_stg(raw) %}
SELECT
    url,
    page_url,
    sha256,
    bytes,
    media_type,
    CAST(retrieved_at AS TIMESTAMPTZ) AS retrieved_at,
    etag,
    last_modified,
    paths
FROM {{ ref(raw) }}
{% endmacro %}

{# 公開する取得したファイルの一覧。1 行が 1 つのファイル #}
{% macro source_file_mart(stg) %}
SELECT * EXCLUDE (paths)
FROM {{ ref(stg) }}
ORDER BY url
{% endmacro %}
