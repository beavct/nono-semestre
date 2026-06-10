MATCH (m:Municipio)<-[:PARTE_DE]-(d:Distrito)<-[:PARTE_DE]-(s:SetorCensitario)<-[:LOCALIZADA_EM]-(e:Escola)
WHERE m.cd_mun IN ['3550308', '3509502', '3548708']
RETURN m.nm_mun AS municipio,
       CASE e.status_funcionamento
         WHEN 1 THEN 'Em Atividade'
         WHEN 2 THEN 'Paralisada'
         WHEN 3 THEN 'Extinta'
         WHEN 4 THEN 'Extinta no Ano Anterior'
         ELSE 'Outro/Não Informado'
       END AS status_funcionamento,
       count(e) AS qtd_escolas
ORDER BY municipio, qtd_escolas DESC;