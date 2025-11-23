-- 1. Remover um item de treino específico (Ex: tirar Leg Press da ficha 1)
DELETE FROM ITEM_TREINO 
WHERE id_ficha = 1 AND id_exercicio = 2;

-- 2. Excluir uma assinatura antiga ou cancelada
DELETE FROM ASSINATURA 
WHERE id_assinatura = 3;

-- 3. Remover um exercício que não será mais usado na academia (Cuidado com FKs!)
-- Nota: Só funciona se nenhum item de treino estiver usando este exercício no momento
DELETE FROM EXERCICIO 
WHERE id_exercicio = 4;