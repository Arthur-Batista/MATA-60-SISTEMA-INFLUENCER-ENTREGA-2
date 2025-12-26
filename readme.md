# Projeto Banco de Dados - Entrega 2 
## Sistema de Agenciamento de Influenciadores Digitais

Este repositório contém a implementação das rotinas avançadas, consultas analíticas e políticas de automação para o sistema de gestão de influenciadores. 

### Instruções para Teste e Execução

Para garantir que a correção ocorra sem erros de chave primária ou inconsistências, siga a ordem de execução abaixo:

#### 1. Sincronização de Sequências (Obrigatório)
Antes de testar as inserções e as Stored Procedures, execute o script de sincronização. Isso ajusta os contadores automáticos (SERIAL/IDENTITY) para o valor máximo atual de cada tabela, evitando erros de "Duplicate Key".
* **Arquivo:** `sincronizacao_sequencias.sql`.

#### 2. Implementação de Rotinas (Procedures e Views)
Certifique-se de que as Stored Procedures e Materialized Views foram criadas no seu ambiente PostgreSQL.
* **Procedures:** `sp_gerencia_influenciador`, `sp_processa_entrega` e `sp_exclusao_segura_campanha`.
* **Views:** `mv_influenciador_resumo` e `mv_financeiro_por_nicho`.

#### 3. Simulação de Telas (Back-end)
Os scripts a seguir simulam as operações das interfaces do sistema:
* **`tela1.sql`**: Executa a lógica de cadastro e validação de influenciadores (1 SELECT, 2 INSERTs, 2 UPDATEs).
* **`tela2.sql`**: Executa o processamento operacional de entregas (2 SELECTs, 1 INSERT, 2 UPDATEs, 1 DELETE).

#### 4. Dashboards Analíticos
Consultas desenvolvidas para suporte à decisão, utilizando JOINS complexos, agregações e subconsultas.
* **`dashboard_estrategico.sql`**: 4 consultas de alto nível (estratégicas).
* **`dashboard_operacional.sql`**: 6 consultas de acompanhamento diário (operacionais).

---

### Requisitos Técnicos Atendidos
* **Linguagem:** SQL ANSI e PL/pgSQL exclusivamente em procedimentos.
* **Consultas Intermediárias:** Mínimo de 3 tabelas e 2 funções (JOIN, GROUP BY, etc.).
* **Consultas Avançadas:** Mínimo de 3 tabelas e 3 funções (SUB-CONSULTAS, JOIN, etc.).

---
**Discentes:** Arthur Batista dos Santos Borges e Greice Kelly Araujo Leal.