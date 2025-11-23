-- Inserindo Planos
INSERT INTO PLANO (id_plano, nome_plano, valor_mensal, duracao_meses, descricao) VALUES 
(1, 'Basic', 79.90, 1, 'Acesso apenas à musculação'),
(2, 'Silver', 99.90, 6, 'Musculação + Aulas Coletivas'),
(3, 'Gold', 129.90, 12, 'Acesso total + Convite para amigo');

-- Inserindo Funcionários (Instrutores e Admins)
INSERT INTO FUNCIONARIO (id_funcionario, nome, cpf, cargo, data_contratacao) VALUES
(1, 'Roberto Silva', '111.222.333-44', 'Instrutor', '2023-01-10'),
(2, 'Maria Souza', '555.666.777-88', 'Administradora', '2023-03-15'),
(3, 'Fernanda Lima', '999.888.777-66', 'Instrutor', '2024-02-01');

-- Inserindo Exercícios
INSERT INTO EXERCICIO (id_exercicio, nome_exercicio, musculo_alvo, equipamento_necessario) VALUES
(1, 'Supino Reto', 'Peito', 'Banco Supino e Barra'),
(2, 'Leg Press 45', 'Pernas', 'Máquina Leg Press'),
(3, 'Puxada Frontal', 'Costas', 'Polia Alta'),
(4, 'Rosca Direta', 'Bíceps', 'Barra ou Halteres');

-- Inserindo Alunos
INSERT INTO ALUNO (id_aluno, nome, cpf, data_nascimento, telefone, email, data_matricula) VALUES
(1, 'Carlos Eduardo', '123.456.789-00', '1995-05-20', '(11) 99999-1111', 'carlos@email.com', '2025-01-10'),
(2, 'Ana Clara', '234.567.890-11', '1998-11-15', '(11) 98888-2222', 'ana@email.com', '2025-02-01'),
(3, 'João Pedro', '345.678.901-22', '2000-07-30', '(11) 97777-3333', 'joao@email.com', '2025-03-05');

-- Inserindo Assinaturas (Vinculando Aluno a Plano)
INSERT INTO ASSINATURA (id_assinatura, data_inicio, data_vencimento, status_pagamento, id_aluno, id_plano) VALUES
(1, '2025-01-10', '2025-02-10', 'Pago', 1, 3), -- Carlos no Plano Gold
(2, '2025-02-01', '2025-03-01', 'Pendente', 2, 1), -- Ana no Plano Basic
(3, '2025-03-05', '2025-04-05', 'Pago', 3, 2); -- João no Plano Silver

-- Inserindo Fichas de Treino
INSERT INTO FICHA_TREINO (id_ficha, data_criacao, objetivo, id_aluno, id_instrutor) VALUES
(1, '2025-01-12', 'Hipertrofia', 1, 1), -- Ficha do Carlos feita pelo Roberto
(2, '2025-02-02', 'Emagrecimento', 2, 3); -- Ficha da Ana feita pela Fernanda

-- Inserindo Itens de Treino (Exercícios dentro da Ficha)
INSERT INTO ITEM_TREINO (id_ficha, id_exercicio, series, repeticoes, carga_kg, observacoes) VALUES
(1, 1, 4, 10, 30, 'Controlar a descida'), -- Supino na ficha do Carlos
(1, 2, 4, 12, 120, 'Pés afastados'), -- Leg Press na ficha do Carlos
(2, 3, 3, 15, 25, 'Foco na execução'); -- Puxada na ficha da Ana