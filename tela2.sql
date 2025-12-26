CREATE OR REPLACE PROCEDURE sp_processa_entrega(
    p_id_item_contrato INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_id_contrato INT;
    v_qtd_pendentes INT;
BEGIN
    SELECT id_contrato 
    INTO v_id_contrato
    FROM tb_item_contrato
    WHERE id_item_contrato = p_id_item_contrato;

    UPDATE tb_item_contrato
    SET st_status = 'Concluido'
    WHERE id_item_contrato = p_id_item_contrato;

    SELECT COUNT(*)
    INTO v_qtd_pendentes
    FROM tb_item_contrato
    WHERE id_contrato = v_id_contrato
    AND st_status <> 'Concluido';

    IF v_qtd_pendentes = 0 THEN
        UPDATE th_campanha tc
        SET st_campanha = 'Concluido' 
        FROM rl_contrato ctr 
        WHERE tc.id_campanha = ctr.id_campanha 
        AND ctr.id_contrato = v_id_contrato;
    END IF;
    COMMIT; 
END;
$$;

-- 1. CHAMADA DA PROCEDURE 
CALL sp_processa_entrega(7);

-- 2. SELECT 1 — Listagem de Itens do Contrato
SELECT
    ic.id_item_contrato,
    ic.ds_entrega,
    ic.st_status,
    ic.dt_prazo
FROM tb_item_contrato ic
WHERE ic.id_contrato = 5;

-- 3. SELECT 2 — Consulta de Pendências
SELECT
    COUNT(*) AS qtd_pendentes
FROM tb_item_contrato
WHERE id_contrato = 5
AND st_status <> 'Concluido';

-- 4. INSERT — Registro de Comunicação 
INSERT INTO tl_registro_comunicacao (
    id_campanha,
    ds_resumo,
    ds_participantes,
    dt_interacao
) VALUES (
    7,
    'Reunião sobre: início da LACEDA (liga acadêmica de ciência e engenharia de dados)',
    'Robespierre Pita e alunos do IC',
    CURRENT_DATE
);

-- 5. UPDATE 1 — Conclusão Manual do Item de Contrato
UPDATE tb_item_contrato
SET st_status = 'Concluido'
WHERE id_item_contrato = 12;

-- 6. UPDATE 2 — Ativação Automática de Campanha 
UPDATE th_campanha
SET st_campanha = 'ativa'
WHERE id_campanha = 7;

-- 7. DELETE — Limpeza de Mensagens Antigas 
DELETE FROM tl_registro_comunicacao
WHERE id_campanha = 7
AND dt_interacao < CURRENT_DATE - INTERVAL '365 days';

-- 8. VERIFICAÇÃO FINAL
SELECT * FROM tl_registro_comunicacao WHERE id_campanha = 7;
SELECT id_contrato, st_status FROM rl_contrato WHERE id_contrato = 5;