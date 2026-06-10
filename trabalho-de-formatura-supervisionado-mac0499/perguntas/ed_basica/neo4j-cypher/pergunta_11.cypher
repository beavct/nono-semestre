MATCH (m:Municipio)<-[:PARTE_DE*1..3]-(d:Distrito)<-[:PARTE_DE*1..2]-(s:SetorCensitario)-[:HAS_PROFILE]->(p:PerfilAlfabetizacao)
WHERE m.cd_mun IN ['3550308', '3509502', '3548708']
  AND NOT (s)<-[:LOCALIZADA_EM]-(:Escola)

WITH m.nm_mun AS municipio,
     d.nm_dist AS distrito,
     s.cd_setor AS codigo_setor,
     coalesce(p.v00901, 0) AS nao_alfabetizados

WHERE nao_alfabetizados > 0
RETURN municipio, distrito, codigo_setor, nao_alfabetizados
ORDER BY nao_alfabetizados DESC
LIMIT 20;