USE GerAutoTech;

-- Cadastrou Serviço/peças 
INSERT INTO Servicos_pecas (descricao, tipo, preco, estoque)
VALUES ('Troca de oleo', 'SERVICO', 90, 0);

INSERT INTO Servicos_pecas (descricao, tipo, preco, estoque)
VALUES ('Fluido de freio DOT 4', 'PECA', 35, 18);

-- Cadastra cliente
INSERT INTO Clientes (nome, cpf, telefone)
VALUES ('Fernanda Lima', 777888999, 619666655);

-- Atualizar precos e estoques, clientes, veículos ou atendimentos
UPDATE Servicos_pecas
SET preco = 120, estoque = 35
WHERE id_item = 1;

UPDATE Atendimentos
SET status = 'CONCLUIDO'
WHERE id_atendimento = 1;

DELETE FROM Clientes
WHERE id_cliente = 1; -- se a cliente 2 ainda não tiver veículo/atendimento vinculado

DELETE FROM Clientes
WHERE id_cliente = 1; -- caso o cliente 1 tenha veículo/atendimento referenciando ele

-- Consulta dados de todas as tabelas
SELECT * FROM Clientes;
SELECT * FROM Veiculos;
SELECT * FROM Servicos_pecas;
SELECT * FROM Atendimentos;