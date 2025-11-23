# Sistema de Controle - Academia AlwaysOn 🏋️‍♂️

Este repositório contém os scripts SQL desenvolvidos para o projeto de banco de dados da **Academia AlwaysOn**. O projeto visa informatizar o controle de alunos, planos, assinaturas e fichas de treino.

## 📋 Descrição do Projeto
O sistema "AlwaysOn" resolve o problema de gestão manual de fichas e pagamentos. Ele permite:
- Cadastrar alunos e instrutores.
- Gerenciar planos de mensalidade e status de pagamento.
- Criar fichas de treino personalizadas com exercícios e cargas.
- Monitorar a frequência dos alunos (Check-in).

## 🗂️ Estrutura do Repositório
- `creates.sql`: (Opcional) Script DDL para criação das tabelas.
- `inserts.sql`: Script DML para povoar o banco com dados de teste.
- `queries.sql`: Consultas SQL (SELECT) demonstrando relatórios gerenciais.
- `updates.sql`: Exemplos de atualização de dados cadastrais e financeiros.
- `deletes.sql`: Exemplos de exclusão e limpeza de dados.

## 🚀 Como Executar
1. Utilize um SGBD compatível (MySQL Workbench ou PostgreSQL/pgAdmin).
2. Crie um database chamado `db_alwayson`.
3. Execute o script de criação de tabelas (baseado no Modelo Lógico).
4. Execute os scripts na ordem numérica sugerida (Inserts primeiro).

## 📊 Modelagem
O projeto foi baseado em um modelo relacional normalizado até a 3ª Forma Normal (3FN), garantindo integridade referencial entre Planos, Assinaturas e Alunos.

---
**Autor:** [Seu Nome Aqui]
**Curso:** Análise e Desenvolvimento de Sistemas