MATCH (m:Municipio)<-[:PARTE_DE]-(d:Distrito)<-[:PARTE_DE*1..2]-(s:SetorCensitario)-[:HAS_PROFILE]->(c:PerfilDomicilioParte1)
WHERE m.cd_mun IN ['3550308', '3509502', '3548708']
  AND c.v00009 > 0

OPTIONAL MATCH (s)<-[:LOCALIZADA_EM]-(e:Escola)
WHERE e.rede_ensino = 3 AND (e.qt_tur_fund_ai > 0 OR e.qt_tur_fund_af > 0)

RETURN m.nm_mun AS municipio, 
       d.nm_dist AS distrito, 
       s.cd_setor AS codigo_setor, 
       c.v00009 AS criancas_dom_improvisados, 
       count(DISTINCT e) AS qtd_escolas_municipais
ORDER BY criancas_dom_improvisados DESC;
