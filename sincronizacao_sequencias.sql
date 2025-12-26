SELECT setval(
    'tb_influenciador_id_influenciador_seq',
    (SELECT MAX(id_influenciador) FROM tb_influenciador)
);
SELECT setval(
    'tb_perfil_social_id_perfil_social_seq',
    (SELECT MAX(id_perfil_social) FROM tb_perfil_social)
);
SELECT setval(
    'tb_item_contrato_id_item_contrato_seq',
    (SELECT MAX(id_item_contrato) FROM tb_item_contrato)
);
SELECT setval(
    'tb_transacao_financeira_id_transacao_financeira_seq',
    (SELECT MAX(id_transacao_financeira) FROM tb_transacao_financeira)
);
SELECT setval(
    'tb_marca_id_marca_seq',
    (SELECT MAX(id_marca) FROM tb_marca)
);
SELECT setval(
    'th_campanha_id_campanha_seq',
    (SELECT MAX(id_campanha) FROM th_campanha)
);
SELECT setval(
    'tb_nicho_id_nicho_seq',
    (SELECT MAX(id_nicho) FROM tb_nicho)
);
SELECT setval(
    'rl_contrato_id_contrato_seq',
    (SELECT MAX(id_contrato) FROM rl_contrato)
);
SELECT setval(
    'tl_registro_comunicacao_id_registro_comunicacao_seq',
    (SELECT MAX(id_registro_comunicacao) FROM tl_registro_comunicacao)
);
SELECT setval(
    'th_metrica_id_metrica_seq',
    (SELECT MAX(id_metrica) FROM th_metrica)
);
SELECT setval(
    'tb_plataforma_id_plataforma_seq',
    (SELECT MAX(id_plataforma) FROM tb_plataforma)
);