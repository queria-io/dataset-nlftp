-- 原典は、属性の無い区画の面積・材積と、樹種の無い小班の林齢を 0 で表す。NULL にし損ねると
-- 平均や件数がずれるので、公開した値に欠測の 0 が残っていないことを確かめる。
SELECT subcompartment_id
FROM {{ ref('mart_landuse_national_forest_subcompartments') }}
WHERE area_ha = 0
    OR (area_ha IS NULL AND (timber_volume_m3 IS NOT NULL OR is_protected_forest IS NOT NULL))
    OR (species_1 IS NULL AND (planned_stand_age_1 = 0 OR stand_age_1 = 0))
    OR (species_2 IS NULL AND (planned_stand_age_2 = 0 OR stand_age_2 = 0))
    OR (species_3 IS NULL AND (planned_stand_age_3 = 0 OR stand_age_3 = 0))
