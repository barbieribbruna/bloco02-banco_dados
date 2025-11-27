-- criar um banco de dados com informações de produtos de um e-commerce

CREATE DATABASE db_ecommerce_pet;

-- a partir desse ponto, todos os comandos serão executados dentro do banco de dados db_sistema_ecommerce

USE db_ecommerce_pet;

-- criar uma tabela de produtos com 5 atributos relevantes

CREATE TABLE tb_produtos_pet (
	id_produto INT AUTO_INCREMENT PRIMARY KEY,				-- identificador único que autoincrementa
    nome VARCHAR(100) NOT NULL,								-- nome do produto, que não pode ser vazio
    categoria VARCHAR(60) NOT NULL,							-- categoria do produto, que não pode ser vazio
    especie VARCHAR(30) NOT NULL,							-- espécie, que não pode ser vazio
    valor DECIMAL(10,2) NOT NULL							-- valor do produto, que não pode ser vazio
);

-- inserir dados na tabela com 8 produtos variados do e-commerce, com valores maiores do que 500 e menores do que 500

INSERT INTO tb_produtos_pet (nome, categoria, especie, valor) VALUES
('Ração Premium Cães Adultos', 'Ração', 'Cão', 320.00),
('Ração Super Premiun Gatos Filhotes', 'Ração', 'Gato', 410.00),
('Brinquedo Corda Reforçada Grande', 'Brinquedo', 'Cão', 45.90),
('Areia Higiênica Sílica 4kg', 'Higiene', 'Gato', 79.90),
('Antipulgas e Carrapatos Spot-On', 'Medicamento', 'Gato', 120.00),
('Casinha de Madeira Porte Médio', 'Acessório', 'Cão', 650.00),
('Arranhador Torre Sisal', 'Acessório', 'Gato', 540.00),
('Desembaraçador de Pêlos', 'Higiene', 'Cão', 150.00);

-- visualizar a tabela com os dados inseridos

SELECT * FROM tb_produtos_pet;

-- selecionar todos os produtos com valor maior do que 500

SELECT * FROM tb_produtos_pet WHERE valor > 500;

-- selecionar todos os produtos com valor menor do que 500

SELECT * FROM tb_produtos_pet WHERE valor < 500;

-- atualizar um registro da tabela por meio de uma query de atualização

UPDATE tb_produtos_pet SET valor = 599.90 WHERE id_produto = 6;

-- visualizar a tabela com a atualização do registro do id_produto = 6

SELECT * FROM tb_produtos_pet;
