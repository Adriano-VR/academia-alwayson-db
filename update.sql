-- 1. Alterar o telefone de um aluno específico
UPDATE ALUNO 
SET telefone = '(11) 90000-9999' 
WHERE id_aluno = 1;

-- 2. Reajustar o valor do plano 'Gold' (Aumento de preço)
UPDATE PLANO 
SET valor_mensal = 139.90 
WHERE nome_plano = 'Gold';

-- 3. Atualizar status de pagamento de 'Pendente' para 'Pago' após confirmação
UPDATE ASSINATURA 
SET status_pagamento = 'Pago' 
WHERE id_assinatura = 2;