SELECT 
    s.nm_mun AS municipio,
    s.nm_dist AS distrito,
    s.cd_setor AS codigo_setor,
    COALESCE(ascdp.v00009, 0) AS criancas_dom_improvisados,
    COUNT(DISTINCT m.co_entidade) AS qtd_escolas_municipais
FROM culturaeduca.datasets.microdados_ed_basica_2024 m
JOIN culturaeduca.datasets.eq_educacao_basica_2024 eq 
  ON m.co_entidade = eq.co_entidade AND m.nu_ano_censo = eq.nu_ano_censo
JOIN culturaeduca.datasets.dtb_setores_censitarios_2022 s 
  ON ST_Contains(s._geom, eq._geom)
JOIN culturaeduca.datasets.agregado_setores_censitarios_2022_domicilios_parte1 ascdp
  ON s.cd_setor = ascdp.cd_setor
WHERE s.cd_mun IN ('3550308', '3509502', '3548708')
  AND m.tp_dependencia = '3'
  AND (m.qt_tur_fund_ai > 0 OR m.qt_tur_fund_af > 0)
  AND COALESCE(ascdp.v00009, 0) > 0
GROUP BY s.nm_mun, s.nm_dist, s.cd_setor, ascdp.v00009
ORDER BY criancas_dom_improvisados DESC;