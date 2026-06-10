MATCH (m:Municipio)<-[:PARTE_DE*1..3]-(d:Distrito)<-[:PARTE_DE*1..2]-(s:SetorCensitario)<-[:LOCALIZADA_EM]-(e:Escola)
WHERE m.cd_mun IN ['3550308', '3509502', '3548708']
  AND (e.in_agua_potavel = 0 OR e.in_agua_inexistente = 1)
RETURN m.nm_mun AS municipio,
       d.nm_dist AS distrito,
       s.cd_setor AS codigo_setor,
       e.id_aparelho AS id_escola,
       e.nm_aparelho AS nome_escola,
       e.in_agua_potavel AS agua_potavel,
       e.in_agua_inexistente AS agua_inexistente
ORDER BY municipio, distrito, nome_escola;