CREATE OR REPLACE PROCEDURE sp_gerencia_influenciador(
    p_nome_civil       VARCHAR,
    p_nome_artistico   VARCHAR,
    p_email            VARCHAR,
    p_dados_bancarios  VARCHAR,
    p_cpf              VARCHAR,
    p_url              VARCHAR,
    p_plataforma       INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE 
    v_id_influenciador INTEGER;
BEGIN
    SELECT id_influenciador 
    INTO v_id_influenciador
    FROM tb_influenciador
    WHERE cd_cpf = p_cpf;

    IF v_id_influenciador IS NULL THEN 

        INSERT INTO tb_influenciador (
            nm_civil,
            nm_artistico,
            ds_email_contato,
            ds_dados_bancarios,
            cd_cpf
        ) VALUES (
            p_nome_civil,
            p_nome_artistico,
            p_email,
            p_dados_bancarios,
            p_cpf
        )
        RETURNING id_influenciador INTO v_id_influenciador;

        INSERT INTO tb_perfil_social (
            cd_url,
            id_influenciador,
            id_plataforma
        ) VALUES (
            p_url,
            v_id_influenciador,
            p_plataforma
        );

    ELSE
        UPDATE tb_influenciador 
        SET nm_civil         = p_nome_civil,
            nm_artistico     = p_nome_artistico,
            ds_email_contato = p_email
        WHERE id_influenciador = v_id_influenciador;

        UPDATE tb_influenciador
        SET ds_dados_bancarios = p_dados_bancarios
        WHERE id_influenciador = v_id_influenciador;

    END IF;
END;
$$;

-- 1. CHAMADA DA PROCEDURE (Cadastro/Atualização Gerenciada)
CALL sp_gerencia_influenciador(
    'Robespierre Pita',
    'PierrePita BD',
    'pierrepita.bd@gmail.com',
    'Banco do Brasil - Ag: 1234 - CC: 56789-0',
    '12345675911',
    'https://instagram.com/pierrepita.bd',            
    1 -- ID da Plataforma (ex: Instagram)
);

-- 2. SELECT — Validação por CPF 
SELECT
    id_influenciador,
    nm_civil,
    nm_artistico,
    ds_email_contato,
    cd_cpf
FROM tb_influenciador
WHERE cd_cpf = '12345675911';

-- 3. INSERT 1 — Cadastro Manual de Influenciador 
INSERT INTO tb_influenciador (
    nm_civil,
    nm_artistico,
    ds_email_contato,
    ds_dados_bancarios,
    cd_cpf
) VALUES (
    'Roberto Soares', 
    'Robertinho Games', 
    'rob12.gms@gmail.com', 
    'Santander Ag:4826 Cc:8601081-4', 
    '04565689423'
);

-- 4. INSERT 2 — Criação de Perfil Social
INSERT INTO tb_perfil_social (
    cd_url,
    id_influenciador,
    id_plataforma
) VALUES (
    'https://tiktok.com/@robertinho_games', 
    (SELECT id_influenciador FROM tb_influenciador WHERE cd_cpf = '04565689423'), 
    2
);

-- 5. UPDATE 1 — Atualização de Dados Pessoais
UPDATE tb_influenciador
SET
    nm_civil = 'Robespierre Pita Alterado',
    nm_artistico = 'PierrePita Pro',
    ds_email_contato = 'contato.novo@ufba.br'
WHERE id_influenciador = 1;

-- 6. UPDATE 2 — Atualização de Dados Bancários 
UPDATE tb_influenciador
SET ds_dados_bancarios = 'Itaú Ag: 9999 Cc: 11122-3'
WHERE id_influenciador = 1; 

-- 7. VISUALIZAÇÃO DOS RESULTADOS
SELECT * FROM tb_influenciador;
SELECT * FROM tb_perfil_social;