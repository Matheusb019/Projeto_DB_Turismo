# Projeto_DB_Turismo
Sistema em MySQL para agência de turismo com 4 entidades principais: pacote, cliente, reserva e pagamento. Utiliza triggers e procedures para validação automática de reservas, valores e integridade financeira. Conta com auditoria e exclusão lógica para recuperação de dados. Projeto de conclusão de curso.

# 🗃️ Sistema de Banco de Dados para Agência de Turismo

> Projeto de conclusão de curso – Especialização em Banco de Dados MySQL

---

## 📖 Visão Geral

Este repositório contém a implementação completa de um banco de dados relacional para uma agência de turismo, desenvolvido em **MySQL 8.0**. O sistema foi projetado para gerenciar o ciclo completo de reservas, pacotes, clientes e pagamentos, com ênfase em integridade referencial, automação de regras de negócio e rastreabilidade de dados.

O projeto foi concebido como portfólio técnico para demonstrar proficiência em:

- Modelagem Entidade-Relacionamento (MER) e normalização;
- Criação de estruturas complexas no SGBD MySQL;
- Desenvolvimento de **triggers**, **stored procedures**, **views** e **eventos**;
- Implementação de estratégias de auditoria e recuperação de dados.

---

## 🧱 Modelagem de Dados

### Entidades Principais

| Entidade               | Descrição                                                                 |
|------------------------|---------------------------------------------------------------------------|
| **Cliente**            | Dados cadastrais dos clientes da agência.                                 |
| **Pacote**             | Pacotes turísticos com descrição, destino, período e valor.               |
| **Reserva**            | Relacionamento entre cliente e pacote, com status e data da reserva.      |
| **GerenciamentoPagamento** | Registro financeiro vinculado à reserva, com valores, formas de pagamento e status. |

### Relacionamentos

- Um **Cliente** pode ter **N reservas**;
- Um **Pacote** pode estar associado a **N reservas**;
- Cada **Reserva** possui **um pagamento** com várias opções de pagamento (relacionamento 1:N com GerenciamentoPagamento);
- As validações de integridade são mantidas por **chaves estrangeiras** e **triggers**.

---

## ⚙️ Funcionalidades Implementadas

### 🔁 Triggers

| Trigger                | Evento        | Finalidade                                                                 |
|------------------------|---------------|----------------------------------------------------------------------------|
| `valida_vagas_reserva` | INSERT |Barra compras quando não possui mais vagas em um determinado pacote.       |
| `validar_pagamento_cliente` | INSERT | Valida o pagamento e verificar qual o cliente pagou.        |
| `tr_validar_viagem_futura` | UPDATE | Confere se a data adicionada na reserva é futura e observa se a data do pacote também é futura.    |

### 📦 Procedures

| Procedure                    | Descrição                                                                 |
|------------------------------|---------------------------------------------------------------------------|
| `inserir_reserva1`  | Insere dados manualmente. |

## 👁️ View

| View                         | Descrição                                                                 |
|------------------------------|---------------------------------------------------------------------------|
| `resumo_financeiro_pacote `  | Saber quanto já foi arrecadado e se ainda tem vaga . |

### 🧾 Auditoria e Dados Mortos

- **Tabela `ea_auditoria`**: registra todas as alterações (INSERT, UPDATE, DELETE) nas reservas, com usuário, data/hora e ação executada.
- **Tabela `morto_cliente`**: armazena reservas canceladas ou excluídas logicamente, permitindo recuperação futura ou análise de histórico.
- **Tabela `morto_auditoria`**: registra as alterações (INSERT,DELETE) na tabela "morto_cliente".

---

## 🧪 Scripts Disponíveis

| Arquivo                           | Conteúdo                                                             |
|-----------------------------------|----------------------------------------------------------------------|
| `backup_agencia.sql`              | Backup geral do banco de dados.                                      |
| `EA_auditoria.sql`                | Criação do sistema de auditoria.                                     |
| `EA_auditoria_morto.sql`          | Criação da auditoria para a tabela morto.                            |
| `EA_Dados_pré_adicionados.sql`    | Todos os dados inseridos no banco.                                   |
| `EA_procedures_trigger_views.sql` | Contém as Triggers,Views e Procedures do banco.                      |
| `EA_segurança_e_backup.sql`       | Criação dos usários, políticas de segurança e do processo de backup. |
| `EA_tabelas.sql`                  | Criação de todas as tabelas do banco.                                |

---



