USE GerAutoTech;

-- Cadastrando novo cliente
INSERT INTO Clientes (nome, cpf, telefone)
VALUES ('Lucas Mendes', 123456789, 619812345);

-- Erro unique
INSERT INTO Clientes (nome, cpf, telefone)
VALUES ('Outro Cliente', 123456789, 619800000);

-- Cadatrar um veiculo ao cliente
INSERT INTO Veiculos (id_cliente, placa, marca_modelo, ano, chassi)
VALUES (1, 'ABC1D23', 'HB20 1.6', 2022, 987654321);

-- Cadastrar veiculo cliente inexistente
INSERT INTO Veiculos (id_cliente, placa, marca_modelo, ano, chassi)
VALUES (999, 'XYZ9W87', 'Onix Plus', 2023, 111222333);

-- Consultar seviços/peças e registrar atendimentos(erro caso gerente não tenha cadastro serviço/peças)
SELECT id_item, descricao, preco, estoque FROM Servicos_pecas;

INSERT INTO Atendimentos (id_cliente, id_veiculo, id_item, quantidade, data_atendimento, status)
VALUES (1, 1, 1, 1, '2026-12-03', 'ABERTO');

-- Alterar preço em Servico_pecas (erro)
UPDATE Servicos_pecas
SET preco = 200
WHERE id_item = 1;

-- Apagar um atendimento (erro)
DELETE FROM Atendimentos WHERE id_atendimento = 1;