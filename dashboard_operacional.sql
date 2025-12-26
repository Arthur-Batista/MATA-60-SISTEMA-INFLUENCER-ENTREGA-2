

-- 1. Carga de Trabalho por Contrato (Volume de Entregas)
SELECT 
    i.nm_civil,
    c.id_contrato,
    COUNT(ic.id_item_contrato) AS total_entregas_previstas,
    MAX(ic.dt_prazo) AS data_ultima_entrega
FROM tb_influenciador i
JOIN rl_contrato c ON i.id_influenciador = c.id_influenciador
JOIN tb_item_contrato ic ON c.id_contrato = ic.id_contrato
GROUP BY i.nm_civil, c.id_contrato
ORDER BY total_entregas_previstas DESC;

-- 2. Gargalo de Entregas por Influenciador
SELECT 
    i.nm_civil,
    i.ds_email_contato,
    COUNT(ic.id_item_contrato) AS entregas_pendentes
FROM tb_influenciador i
JOIN rl_contrato c ON i.id_influenciador = c.id_influenciador
JOIN tb_item_contrato ic ON c.id_contrato = ic.id_contrato
WHERE ic.st_status = 'Em andamento'
GROUP BY i.nm_civil, i.ds_email_contato
ORDER BY entregas_pendentes DESC;

-- Gráfico 3 — Volumetria de Itens por Status e Alcance de Talentos
SELECT 
    ic.st_status AS status_item,
    COUNT(ic.id_item_contrato) AS total_itens_gerados,
    COUNT(DISTINCT ctr.id_contrato) AS qtd_contratos_afetados,
    COUNT(DISTINCT i.id_influenciador) AS qtd_influenciadores_envolvidos 
FROM rl_contrato ctr
JOIN tb_item_contrato ic ON ctr.id_contrato = ic.id_contrato
JOIN tb_influenciador i ON ctr.id_influenciador = i.id_influenciador 
GROUP BY ic.st_status
ORDER BY total_itens_gerados DESC;

-- Gráfico 4 — Média de Valores de Transação por Status e Alcance de Marcas
SELECT 
    tf.st_status AS status_pagamento,
    COUNT(tf.id_transacao_financeira) AS qtd_transacoes,
    AVG(tf.vl_valor) AS media_valor_transacao,
    COUNT(DISTINCT m.id_marca) AS qtd_marcas_envolvidas 
FROM tb_transacao_financeira tf
JOIN rl_contrato ctr ON tf.id_contrato = ctr.id_contrato
JOIN th_campanha cp ON ctr.id_campanha = cp.id_campanha 
JOIN tb_marca m ON cp.id_marca = m.id_marca 
GROUP BY tf.st_status;


-- Gráfico 5 — Volume de Campanhas e Execução Financeira por Marca
SELECT 
    m.nm_razao_social,
    COUNT(DISTINCT c.id_campanha) AS qtd_campanhas,
    SUM(DISTINCT c.vl_orcamento) AS volume_planejado_total,
    SUM(ctr.vl_total) AS volume_efetivamente_contratado 
FROM tb_marca m
JOIN th_campanha c ON m.id_marca = c.id_marca
LEFT JOIN rl_contrato ctr ON c.id_campanha = ctr.id_campanha 
GROUP BY m.nm_razao_social 
ORDER BY volume_planejado_total DESC;


-- Gráfico 6 — Concentração de Perfis e Influenciadores por Plataforma
SELECT 
    p.nm_plataforma,
    COUNT(ps.id_perfil_social) AS total_perfis_cadastrados,
    COUNT(DISTINCT i.id_influenciador) AS qtd_influenciadores_unicos, 
    MAX(ps.cd_url) AS exemplo_url_recente
FROM tb_plataforma p
JOIN tb_perfil_social ps ON p.id_plataforma = ps.id_plataforma
JOIN tb_influenciador i ON ps.id_influenciador = i.id_influenciador 
GROUP BY p.nm_plataforma
ORDER BY total_perfis_cadastrados DESC;

CREATE OR REPLACE PROCEDURE sp_exclusao_segura_campanha(
    p_id_campanha INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_id_verificacao INT;
BEGIN
    SELECT id_campanha INTO v_id_verificacao 
    FROM th_campanha 
    WHERE id_campanha = p_id_campanha;

    IF v_id_verificacao IS NOT NULL THEN

        DELETE FROM tl_registro_comunicacao 
        WHERE id_campanha = p_id_campanha;

        DELETE FROM tb_item_contrato
        WHERE id_contrato IN (
            SELECT id_contrato FROM rl_contrato WHERE id_campanha = p_id_campanha
        );
        
        DELETE FROM tb_transacao_financeira
        WHERE id_contrato IN (
            SELECT id_contrato FROM rl_contrato WHERE id_campanha = p_id_campanha
        );

        DELETE FROM rl_contrato WHERE id_campanha = p_id_campanha;

        DELETE FROM th_campanha WHERE id_campanha = p_id_campanha;
        COMMIT;
    END IF;
END;
$$;

