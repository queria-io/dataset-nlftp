-- 500mメッシュは1kmメッシュと同じ推計を細かい粒度で集計し直したもので、
-- メッシュコードの先頭8桁が1kmメッシュのコードになる。粒度をまたいだ結合は
-- この桁で行うため、対応が崩れていないことを検査する。
SELECT DISTINCT substr(mesh_code, 1, 8) AS mesh_1km_code
FROM {{ ref('mart_population_future_population_by_mesh_500m') }}
WHERE substr(mesh_code, 1, 8) NOT IN (
    SELECT mesh_code FROM {{ ref('mart_population_future_population_by_mesh_1km') }}
)
