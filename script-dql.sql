
-- =============================================
-- SISTEMA DE GESTAO DA COOPERATIVA DE CANA
-- ARQUIVO: script-dql.sql
-- DQL - CONSULTAS AO BANCO DE DADOS
-- =============================================

USE SistemaCooperativa;

-- =============================================
-- CONSULTA 1: DADOS DOS PRODUTORES
-- =============================================

SELECT
    idProdutor,
    nome,
    cpf,
    cidade
FROM Produtor;


-- =============================================
-- CONSULTA 2: ENTREGAS DE CANA COM JOIN
-- =============================================
-- Mostra o produtor, a usina e os dados da entrega.

SELECT
    p.nome AS Produtor,
    u.nomeUsina AS Usina,
    e.dataEntrega AS Data,
    e.toneladas AS Toneladas,
    e.valorPago AS Valor_Pago
FROM Entrega_Cana e
INNER JOIN Produtor p
    ON e.idProdutor = p.idProdutor
INNER JOIN Usina u
    ON e.idUsina = u.idUsina
ORDER BY e.dataEntrega DESC, e.valorPago DESC;


-- =============================================
-- CONSULTA 3: TOTAL RECEBIDO POR PRODUTOR
-- =============================================
-- Soma as toneladas e os valores recebidos.

SELECT
    p.nome AS Produtor,
    SUM(e.toneladas) AS Total_Toneladas,
    SUM(e.valorPago) AS Total_Recebido
FROM Produtor p
INNER JOIN Entrega_Cana e
    ON p.idProdutor = e.idProdutor
GROUP BY p.idProdutor, p.nome;


-- =============================================
-- CONSULTA 4: CONTRIBUICOES ANUAIS
-- =============================================

SELECT
    p.nome AS Produtor,
    c.anoReferencia AS Ano,
    c.percentual AS Percentual,
    c.valorContribuicao AS Valor,
    c.statusPagamento AS Situacao
FROM Contribuicao_Anual c
INNER JOIN Produtor p
    ON c.idProdutor = p.idProdutor;


-- =============================================
-- CONSULTA 5: COMPRAS E SEUS ITENS
-- =============================================
-- Mostra os insumos adquiridos por cada produtor
-- e calcula o subtotal de cada item.

SELECT
    c.idCompra AS Compra,
    c.dataCompra AS Data,
    p.nome AS Produtor,
    i.nomeInsumo AS Insumo,
    item.quantidade AS Quantidade,
    item.precoPraticado AS Preco_Unitario,
    (item.quantidade * item.precoPraticado) AS Subtotal
FROM Compra c
INNER JOIN Produtor p
    ON c.idProdutor = p.idProdutor
INNER JOIN Item_Compra item
    ON c.idCompra = item.idCompra
INNER JOIN Insumo i
    ON item.idInsumo = i.idInsumo
ORDER BY c.idCompra;


-- =============================================
-- CONSULTA 6: TOTAL GASTO POR PRODUTOR
-- =============================================

-- CONSULTA 6: VALOR TOTAL DOS ITENS
-- Soma o valor dos itens de todas as compras,
-- independentemente do status da compra.

SELECT
    p.nome AS Produtor,
    SUM(item.quantidade * item.precoPraticado) AS Total_Gasto
FROM Produtor p
INNER JOIN Compra c
    ON p.idProdutor = c.idProdutor
INNER JOIN Item_Compra item
    ON c.idCompra = item.idCompra
GROUP BY p.idProdutor, p.nome;


-- =============================================
-- CONSULTA 7: VISITAS TECNICAS
-- =============================================

SELECT
    p.nome AS Produtor,
    a.nome AS Agronomo,
    v.dataVisita AS Data_Visita,
    v.observacoes AS Observacoes,
    v.recomendacoes AS Recomendacoes
FROM Visita_Tecnica v
INNER JOIN Produtor p
    ON v.idProdutor = p.idProdutor
INNER JOIN Agronomo a
    ON v.idAgronomo = a.idAgronomo
ORDER BY v.dataVisita;


-- =============================================
-- CONSULTA 8: CONFERENCIA DOS REGISTROS
-- =============================================
-- Verifica a quantidade de registros em cada tabela.

SELECT 'Produtor' AS Tabela, COUNT(*) AS Quantidade FROM Produtor
UNION ALL
SELECT 'Usina', COUNT(*) FROM Usina
UNION ALL
SELECT 'Entrega_Cana', COUNT(*) FROM Entrega_Cana
UNION ALL
SELECT 'Contribuicao_Anual', COUNT(*) FROM Contribuicao_Anual
UNION ALL
SELECT 'Insumo', COUNT(*) FROM Insumo
UNION ALL
SELECT 'Compra', COUNT(*) FROM Compra
UNION ALL
SELECT 'Item_Compra', COUNT(*) FROM Item_Compra
UNION ALL
SELECT 'Agronomo', COUNT(*) FROM Agronomo
UNION ALL
SELECT 'Visita_Tecnica', COUNT(*) FROM Visita_Tecnica;


-- =====================================================
-- ETAPA 2 - INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- =====================================================

-- Cenário 1: identificar produtores fictícios de teste
SELECT idProdutor, codigoProdutor, nome, cpf, statusCadastro
FROM Produtor
WHERE idProdutor IN (6, 7, 8);

-- Resultado encontrado:
-- ID 6 | TESTE001 | Produtor Teste 1
-- ID 7 | TESTE002 | Produtor Teste 2
-- ID 8 | TESTE003 | Produtor Teste 3


-- Verificação de relacionamentos antes da exclusão
SELECT 'Entrega_Cana' AS tabela, COUNT(*) AS quantidade
FROM Entrega_Cana
WHERE idProdutor IN (6, 7, 8)
UNION ALL
SELECT 'Contribuicao_Anual', COUNT(*)
FROM Contribuicao_Anual
WHERE idProdutor IN (6, 7, 8)
UNION ALL
SELECT 'Compra', COUNT(*)
FROM Compra
WHERE idProdutor IN (6, 7, 8)
UNION ALL
SELECT 'Visita_Tecnica', COUNT(*)
FROM Visita_Tecnica
WHERE idProdutor IN (6, 7, 8);

-- Resultado:
-- Entrega_Cana: 0
-- Contribuicao_Anual: 0
-- Compra: 0
-- Visita_Tecnica: 0
-- =============================================
-- ETAPA 2 - INVESTIGACAO PARA SANEAMENTO (UPDATES)
-- CENARIO: Conferencia das entregas de cana
-- =============================================

-- Investigacao: localizar as tres entregas
-- que serao atualizadas no cenario simulado.

SELECT idEntrega, dataEntrega, statusConferencia
FROM Entrega_Cana
WHERE idEntrega IN (1, 2, 3);

-- Resultado encontrado:
-- idEntrega 1 | 2026-01-15 | PENDENTE
-- idEntrega 2 | 2026-02-10 | PENDENTE
-- idEntrega 3 | 2026-02-20 | PENDENTE

-- Investigacao: localizar compras para auditoria.
SELECT idCompra, dataCompra, statusCompra
FROM Compra
WHERE idCompra IN (1, 2, 4);

-- Resultado encontrado:
-- idCompra 1 | 2026-02-05 | PAGA
-- idCompra 2 | 2026-02-12 | PAGA
-- idCompra 4 | 2026-03-15 | ABERTA

-- Investigacao: localizar contribuicoes para auditoria.
SELECT idContribuicao, anoReferencia, statusPagamento,
       autorizado, dataPagamento
FROM Contribuicao_Anual
WHERE idContribuicao IN (1, 2, 3, 4);

-- Resultado encontrado:
-- ID 1 | 2026 | PAGO | 1 | 2026-03-20
-- ID 2 | 2026 | PENDENTE | 0 | NULL
-- ID 3 | 2026 | PAGO | 1 | 2026-03-25
-- ID 4 | 2026 | PENDENTE | 0 | NULL

-- RESULTADOS APOS AS ATUALIZACOES

-- Entrega_Cana:
-- ID 1: CONFERIDA
-- ID 2: CONFERIDA
-- ID 3: CONFERIDA

-- Compra:
-- ID 1: CANCELADA
-- ID 2: CANCELADA
-- ID 4: PAGA

-- Contribuicao_Anual:
-- ID 2: autorizado = 1, statusPagamento = PENDENTE
-- ID 4: autorizado = 1, statusPagamento = PENDENTE

-- =============================================
-- ETAPA 3 - RELATORIOS GERENCIAIS
-- RELATORIO 3.1 - DETALHAMENTO DAS COMPRAS
-- =============================================

-- Quais produtores realizaram compras e quais
-- insumos foram adquiridos?

SELECT
    p.nome AS Produtor,
    c.idCompra,
    c.dataCompra,
    i.nomeInsumo AS Insumo,
    item.quantidade,
    item.precoPraticado,
    (item.quantidade * item.precoPraticado) AS Subtotal
FROM Compra c
INNER JOIN Produtor p
    ON c.idProdutor = p.idProdutor
INNER JOIN Item_Compra item
    ON c.idCompra = item.idCompra
INNER JOIN Insumo i
    ON item.idInsumo = i.idInsumo
ORDER BY c.dataCompra DESC, Subtotal DESC;

-- RESULTADO:
-- Consulta executada com sucesso.
-- Foram retornados 10 itens de compra,
-- distribuídos entre 5 produtores e 5 compras.
-- O relatório apresenta o subtotal de cada item.
-- A ordenação considera a data da compra
-- (mais recente primeiro) e o subtotal
-- (maior primeiro).

-- =============================================
-- RELATORIO 3.2 - PRODUTORES SEM COMPRAS EM ABERTO
-- =============================================

-- Identifica produtores que nao possuem compras
-- em aberto e, consequentemente, nao possuem
-- itens associados a essas compras.

SELECT
    p.idProdutor,
    p.nome AS Produtor,
    c.idCompra,
    item.idInsumo
FROM Produtor p
LEFT JOIN Compra c
    ON p.idProdutor = c.idProdutor
    AND c.statusCompra = 'ABERTA'
LEFT JOIN Item_Compra item
    ON c.idCompra = item.idCompra
WHERE c.idCompra IS NULL
ORDER BY p.nome;

-- RESULTADO:
-- Foram encontrados 5 produtores sem compras em aberto.
-- Os campos idCompra e idInsumo retornaram NULL.

-- =============================================
-- RELATORIO 3.3 - TOTAL GASTO POR PRODUTOR
-- =============================================

-- Mostra a quantidade de compras pagas e o total
-- gasto por cada produtor, em ordem decrescente.

SELECT
    p.nome AS Produtor,
    COUNT(DISTINCT c.idCompra) AS Quantidade_Compras,
    SUM(item.quantidade * item.precoPraticado) AS Total_Gasto
FROM Produtor p
INNER JOIN Compra c
    ON p.idProdutor = c.idProdutor
INNER JOIN Item_Compra item
    ON c.idCompra = item.idCompra
WHERE c.statusCompra = 'PAGA'
GROUP BY p.idProdutor, p.nome
ORDER BY Total_Gasto DESC;

-- RESULTADO:
-- Joao Pedro: 1 compra paga, total de R$ 1.300,00
-- Mariana Bezerra: 1 compra paga, total de R$ 790,00
-- Valeria Souza: 1 compra paga, total de R$ 680,00
-- Compras canceladas nao foram consideradas.

-- =============================================
-- FIM DO SCRIPT DQL
-- ETAPA 3 - RELATORIOS GERENCIAIS CONCLUIDOS
-- =============================================
