CREATE DATABASE GerAutoTech;
USE GerAutoTech;


CREATE TABLE Clientes( 
 id_cliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,  
 nome VARCHAR(20) NOT NULL,  
 cpf INT UNIQUE,  
 telefone INT NOT NULL  
);

CREATE TABLE Veiculos( 
 id_veiculo INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
 id_cliente INT NOT NULL,
 placa VARCHAR(7) NOT NULL UNIQUE,  
 marca_modelo VARCHAR(20) NOT NULL,  
 ano INT NOT NULL,  
 chassi INT NOT NULL UNIQUE,
 FOREIGN KEY(id_cliente) 
 REFERENCES Clientes(id_cliente)
);

CREATE TABLE Servicos_pecas( 
 id_item INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
 descricao VARCHAR(100) NOT NULL,  
 tipo VARCHAR(10) NOT NULL,  
 preco INT NOT NULL,  
 estoque INT NOT NULL
);

CREATE TABLE Atendimentos( 
 id_atendimento INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
 id_cliente INT NOT NULL,  
 id_veiculo INT NOT NULL,  
 id_item INT NOT NULL,  
 quantidade INT NOT NULL,  
 data_atendimento DATE NOT NULL,  
 status VARCHAR(15) NOT NULL,
 FOREIGN KEY(id_cliente) 
 REFERENCES Clientes(id_cliente),
 FOREIGN KEY(id_veiculo) 
 REFERENCES Veiculos(id_veiculo),
 FOREIGN KEY(id_item) 
 REFERENCES Servicos_pecas(id_item)
);

SELECT user, host FROM mysql.user;
SELECT USER();

-- Criando usuarios
CREATE USER '2F7DYrA7WyUrNXo.gerente'@'%' IDENTIFIED BY '123456';

CREATE USER '2F7DYrA7WyUrNXo.atendente'@'%' IDENTIFIED BY 'Aten@Auto01';

CREATE USER '2F7DYrA7WyUrNXo.mecanico'@'%' IDENTIFIED BY 'MecAuto01';

CREATE USER '2F7DYrA7WyUrNXo.contador'@'%' IDENTIFIED BY 'Cont@Auto01';

-- Permissões 
GRANT ALL PRIVILEGES ON GerAutoTech.* TO '2F7DYrA7WyUrNXo.gerente'@'%';

GRANT SELECT ON GerAutoTech.* TO '2F7DYrA7WyUrNXo.atendente'@'%';
GRANT INSERT, UPDATE ON GerAutoTech.clientes TO '2F7DYrA7WyUrNXo.atendente'@'%';
GRANT INSERT, UPDATE ON GerAutoTech.veiculos TO '2F7DYrA7WyUrNXo.atendente'@'%';
GRANT INSERT, UPDATE ON GerAutoTech.atendimentos TO '2F7DYrA7WyUrNXo.atendente'@'%';

GRANT SELECT ON GerAutoTech.atendimentos TO '2F7DYrA7WyUrNXo.mecanico'@'%';
GRANT SELECT ON GerAutoTech.veiculos TO '2F7DYrA7WyUrNXo.mecanico'@'%';
GRANT SELECT ON GerAutoTech.servicos_pecas TO '2F7DYrA7WyUrNXo.mecanico'@'%';
GRANT UPDATE ON GerAutoTech.atendimentos TO '2F7DYrA7WyUrNXo.mecanico'@'%';

GRANT SELECT ON GerAutoTech.* TO '2F7DYrA7WyUrNXo.contador'@'%';





GRANT ALL PRIVILEGES ON GerAutoTech.* TO '2F7DYrA7WyUrNXo.gerente'@'%';