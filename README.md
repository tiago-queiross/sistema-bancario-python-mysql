# 🏦 Sistema Bancário & Rotinas de Dados (MySQL + Python)

Simulação prática das rotinas diárias de um **Analista de Dados / Desenvolvedor Júnior** em uma instituição financeira (**Banco T&Q**), desenvolvida para consolidar habilidades de modelagem relacional, consultas analíticas em SQL e automação em Python.

---

## 🛠️ Tecnologias Utilizadas
* **Banco de Dados:** MySQL / MySQL Workbench (DDL, DML, `INNER JOIN`, `GROUP BY`, `SUM`, `COUNT`, `UPDATE`)
* **Linguagem de Programação:** Python 3 (`mysql-connector-python`, módulo `csv`, estruturas condicionais e laços de repetição)
* **Ambiente & Versionamento:** Visual Studio Code e GitHub

---

## 📋 Entregáveis Desenvolvidos por Demanda (Tickets)

1. **`ticket_001_clientes.sql`** — Criação do banco de dados `banco_tq`, modelagem da tabela `clientes` e consultas de filtro e ordenação (`WHERE`, `ORDER BY`).
2. **`ticket_002_contas_join.sql`** — Criação da tabela `contas` com chave estrangeira (`FOREIGN KEY`) e relatórios cruzados (`INNER JOIN`) para monitoramento de saldos e cheque especial.
3. **`ticket_003_analise_credito.py`** — Motor automatizado em Python para análise de concessão de crédito baseado em comprometimento máximo de renda (30%) e faixas de score.
4. **`ticket_004_transacoes_kpi.sql`** — Registro de movimentações financeiras (`PIX`, `TED`, `Saque`, `Depósito`, `Pagamento`), agregação de volume (`GROUP BY`, `SUM`, `COUNT`) e cruzamento de 3 tabelas para prevenção a fraudes.
5. **`ticket_005_monitoramento_lote.py`** — Processamento em lote com laço `for` em Python para fechamento financeiro diário e disparo automático de alertas de transações acima de R$ 10.000,00.
6. **`ticket_006_manutencao_dados.sql`** — Rotinas seguras de atualização cadastral e migração de segmento (`UPDATE` com `WHERE` por chave primária).
7. **`ticket_007_python_mysql.py`** — Integração direta entre Python e MySQL (`mysql-connector-python`) para leitura em tempo real da base de clientes.
8. **`ticket_008_exportar_relatorio.py`** — Pipeline automatizado que executa `INNER JOIN` no MySQL e exporta o relatório gerencial **`relatorio_contas_banco_tq.csv`** pronto para Excel.

---

## 👨‍💻 Autor
**Tiago Queirós** — Estudante de Análise e Desenvolvimento de Sistemas (UNINOVE) | Graduado em Engenharia de Produção 
🔗 [LinkedIn](https://linkedin.com) | 💻 [GitHub](https://github.com)

