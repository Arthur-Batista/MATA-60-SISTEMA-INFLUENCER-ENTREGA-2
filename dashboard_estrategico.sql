CREATE MATERIALIZED VIEW mv_financeiro_por_nicho AS
SELECT 
    n.nm_nicho,
    COUNT(ctr.id_contrato) AS qtd_contratos,
    SUM(ctr.vl_total) AS faturamento_nicho
FROM TB_NICHO n
JOIN RL_INFLUENCIADOR_NICHO rin ON n.id_nicho = rin.id_nicho
JOIN TB_INFLUENCIADOR i ON rin.id_influenciador = i.id_influenciador
JOIN RL_CONTRATO ctr ON i.id_influenciador = ctr.id_influenciador
GROUP BY n.nm_nicho;


--1. Comparativo de Ticket Médio por Plataforma vs. Média Global
SELECT 
    p.nm_plataforma,
    COUNT(ctr.id_contrato) AS qtd_contratos,
    AVG(ctr.vl_total) AS media_contrato_plataforma,
    (SELECT AVG(vl_total) FROM RL_CONTRATO) AS media_global_agencia
FROM TB_PLATAFORMA p
JOIN TB_PERFIL_SOCIAL ps ON p.id_plataforma = ps.id_plataforma
JOIN TB_INFLUENCIADOR i ON ps.id_influenciador = i.id_influenciador
JOIN RL_CONTRATO ctr ON i.id_influenciador = ctr.id_influenciador
GROUP BY p.nm_plataforma
HAVING AVG(ctr.vl_total) > (SELECT AVG(vl_total) FROM RL_CONTRATO)
ORDER BY media_contrato_plataforma DESC;


-- 2. Taxa de Execução do Orçamento (Budget Burn Rate
SELECT 
    m.nm_razao_social,
    c.nm_campanha,
    c.vl_orcamento AS orcamento_planejado,
    SUM(ctr.vl_total) AS total_gasto,
    (SUM(ctr.vl_total) / c.vl_orcamento) * 100 AS percentual_uso
FROM TB_MARCA m
JOIN TH_CAMPANHA c ON m.id_marca = c.id_marca
JOIN RL_CONTRATO ctr ON c.id_campanha = ctr.id_campanha
GROUP BY m.nm_razao_social, c.nm_campanha, c.vl_orcamento
HAVING (SUM(ctr.vl_total) / c.vl_orcamento) > 0.8
ORDER BY percentual_uso DESC;

--3. Índice de Recorrência (Fidelização Marca-Influenciador)
SELECT 
    m.nm_razao_social AS nome_marca,
    i.nm_civil AS nome_influenciador,
    COUNT(DISTINCT c.id_campanha) AS total_campanhas,
    SUM(ctr.vl_total) AS valor_total_investido
FROM TB_MARCA m
JOIN TH_CAMPANHA c ON m.id_marca = c.id_marca
JOIN RL_CONTRATO ctr ON c.id_campanha = ctr.id_campanha
JOIN TB_INFLUENCIADOR i ON ctr.id_influenciador = i.id_influenciador
GROUP BY m.nm_razao_social, i.nm_civil
HAVING COUNT(DISTINCT c.id_campanha) > 1
ORDER BY valor_total_investido DESC;


-- 4. Mostrar quanto cada Nicho representa do dinheiro total da agência
SELECT 
    nm_nicho,
    qtd_contratos,
    faturamento_nicho,
      (faturamento_nicho / (SELECT SUM(faturamento_nicho) FROM mv_financeiro_por_nicho) * 100)  AS participacao_receita_total
FROM mv_financeiro_por_nicho
ORDER BY faturamento_nicho DESC;