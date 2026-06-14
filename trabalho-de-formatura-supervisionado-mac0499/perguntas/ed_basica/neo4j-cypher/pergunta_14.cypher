MATCH (m:Municipio)<-[:PARTE_DE]-(d:Distrito)<-[:PARTE_DE*1..2]-(s:SetorCensitario)-[:HAS_PROFILE]->(d:PerfilDomicilioParte1)
MATCH (s)<-[:LOCALIZADA_EM]-(e:Escola)
WHERE m.cd_mun IN ['3550308', '3509502', '3548708']
  AND (e.qt_tur_fund_ai > 0 OR e.qt_tur_fund_af > 0 OR e.qt_tur_fund > 0)
  AND d.v00006 > 50
RETURN m.nm_mun AS municipio, 
       d.nm_dist AS distrito, 
       s.cd_setor AS codigo_setor, 
       e.id_aparelho AS id_escola, 
       e.nm_aparelho AS nome_escola, 
       d.v00006 AS moradores_dom_improvisados
ORDER BY moradores_dom_improvisados DESC;
