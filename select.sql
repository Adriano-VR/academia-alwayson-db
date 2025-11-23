-- 1. Consulta Simples: Listar todos os alunos ativos (exemplo de WHERE)
SELECT nome, email, telefone 
FROM ALUNO 
ORDER BY nome ASC;

-- 2. Consulta com JOIN: Ver qual plano cada aluno contratou e o valor
SELECT A.nome AS Nome_Aluno, P.nome_plano AS Plano, P.valor_mensal
FROM ALUNO A
JOIN ASSINATURA S ON A.id_aluno = S.id_aluno
JOIN PLANO P ON S.id_plano = P.id_plano;

-- 3. Consulta com Filtro Específico: Listar assinaturas com pagamento 'Pendente'
SELECT A.nome, S.data_vencimento, P.nome_plano
FROM ASSINATURA S
JOIN ALUNO A ON S.id_aluno = A.id_aluno
JOIN PLANO P ON S.id_plano = P.id_plano
WHERE S.status_pagamento = 'Pendente';

-- 4. Consulta Complexa (3 tabelas): Detalhes da Ficha de Treino do 'Carlos'
SELECT F.objetivo, E.nome_exercicio, I.series, I.repeticoes, I.carga_kg
FROM FICHA_TREINO F
JOIN ITEM_TREINO I ON F.id_ficha = I.id_ficha
JOIN EXERCICIO E ON I.id_exercicio = E.id_exercicio
JOIN ALUNO A ON F.id_aluno = A.id_aluno
WHERE A.nome LIKE 'Carlos%';

-- 5. Agregação: Contar quantos alunos existem em cada plano
SELECT P.nome_plano, COUNT(S.id_assinatura) AS total_alunos
FROM PLANO P
JOIN ASSINATURA S ON P.id_plano = S.id_plano
GROUP BY P.nome_plano;