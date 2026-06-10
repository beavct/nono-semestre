SELECT 
    s.nm_mun AS municipio,
    CASE 
        WHEN m.tp_situacao_funcionamento = '1' THEN 'Em Atividade'
        WHEN m.tp_situacao_funcionamento = '2' THEN 'Paralisada'
        WHEN m.tp_situacao_funcionamento = '3' THEN 'Extinta'
        WHEN m.tp_situacao_funcionamento = '4' THEN 'Extinta no Ano Anterior'
        ELSE 'Outro/Não Informado'
    END AS status_funcionamento,
    COUNT(DISTINCT m.co_entidade) AS qtd_escolas
FROM culturaeduca.datasets.microdados_ed_basica_2024 m
JOIN culturaeduca.datasets.eq_educacao_basica_2024 eq 
  ON m.co_entidade = eq.co_entidade 
 AND m.nu_ano_censo = eq.nu_ano_censo
JOIN culturaeduca.datasets.dtb_setores_censitarios_2022 s 
  ON ST_Contains(s._geom, eq._geom)
WHERE s.cd_mun IN ('3550308', '3509502', '3548708')
GROUP BY s.nm_mun, m.tp_situacao_funcionamento
ORDER BY s.nm_mun, qtd_escolas DESC;