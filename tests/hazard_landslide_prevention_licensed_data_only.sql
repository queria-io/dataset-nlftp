-- 都道府県と所管省庁の組み合わせに、収録可能な利用条件の行があることを確かめる。
SELECT DISTINCT z.prefecture_code, z.competent_agency
FROM {{ ref('mart_hazard_landslide_prevention_zones') }} AS z
LEFT JOIN {{ ref('raw_landslide_prevention_terms') }} AS t
    ON z.prefecture_code = t.prefecture_code
    AND z.competent_agency = t.agency_name
WHERE t.redistribution_allowed IS DISTINCT FROM true
