USE GerAutoTech;

-- Consultar todas as tabelas (única permissão)
SELECT * FROM Clientes;
SELECT * FROM Veiculos;
SELECT * FROM Servicos_pecas;
SELECT * FROM Atendimentos;

-- Inserir cliente
INSERT INTO Clientes (nome, cpf, telefone)
VALUES ('Ana Paula', 444555666, 619777788);

-- Alterar dados de cliente
UPDATE Clientes
SET telefone = 619000011
WHERE id_cliente = 1;

-- Alterar preço ou estoque
UPDATE Servicos_pecas
SET preco = 150
WHERE id_item = 1;

-- Apagar atendimento
DELETE FROM Atendimentos WHERE id_atendimento = 1;