-- Consultar atendimentos, veiculos e serviços/peças
USE GerAutoTech;

SELECT id_atendimento, id_veiculo, id_item, quantidade, data_atendimento, status
FROM Atendimentos;

SELECT id_veiculo, placa, marca_modelo, ano
FROM Veiculos;

SELECT id_item, descricao, tipo, estoque
FROM Servicos_pecas;

-- Consultar a tabela clientes (erro)
SELECT nome, cpf, telefone FROM Clientes;

-- Atualizar o status so atendimento
UPDATE Atendimentos
SET status = 'CONCLUIDO'
WHERE id_atendimento = 30001;

-- Cadastrar novo atendimento (erro)	
INSERT INTO Atendimentos (id_cliente, id_veiculo, id_item, quantidade, data_atendimento, status)
VALUES (1, 1, 1, 1, '2026-12-03', 'ABERTO');

-- Apagar um atendimento (erro)
DELETE FROM Atendimentos WHERE id_atendimento = 1;

-- Apagar um veiculo (erro)
DELETE FROM Veiculos WHERE id_veiculo = 1;