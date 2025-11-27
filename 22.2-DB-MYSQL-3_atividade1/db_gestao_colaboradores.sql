-- criar um banco de dados para um serviço de RH de uma empresa

CREATE DATABASE db_gestao_colaboradores;

USE db_gestao_colaboradores;

-- criar uma tabela de colaboradores com 5 atributos

CREATE TABLE tb_colaboradores (
	id_colaborador INT AUTO_INCREMENT PRIMARY KEY,		-- identificador único que autoincrementa
    nome VARCHAR(100) NOT NULL,		   					-- nome do colaborador, que não pode ser vazio
    cargo VARCHAR(60),					   				-- cargo/função, que não pode ser vazio
    departamento VARCHAR(60) NOT NULL,					-- departamento ao qual o cargo está vinculado e não pode ser vazio
    salario DECIMAL(10,2) NOT NULL		   				-- salário do colaborador, com 10 dígitos, sendo 2 pós vírgula/ponto
);

-- inserir na tabela, no mínimo, 5 dados (registros)

INSERT INTO tb_colaboradores (nome, cargo, departamento, salario) VALUES
('Theo Andronikos', 'DevOps Sênior', 'TI', 15000.00),
('Aster Perseus', 'Desenvolvedor Júnior', 'TI', 3000.00),
('Niko Ptolemaios', 'Cientista de Dados Pleno', 'TI', 12000.00),
('Phoebe Dione', 'Gerente de Projetos', 'TI', 4500.00),
('Gaia Themis', 'Analista de RH', 'Recursos Humanos', 2500.00);

-- visualizar os registros inseridos

SELECT * FROM tb_colaboradores;

-- selecionar dados de colaboradores com salário maior do que 2000.00

SELECT * FROM tb_colaboradores WHERE salario > 2000.00;

-- selecionar dados de colaboradores com salário menor do que 2000.00

SELECT * FROM tb_colaboradores WHERE salario < 2000.00;

-- visualizar a tabela com a coluna id

SELECT * FROM tb_colaboradores;

-- atualizar um registro da tabela por meio de uma query de atualização (atualizar cargo e salário do id_colaborador = 2)

UPDATE tb_colaboradores SET cargo = 'Desenvolvedor Pleno', salario = 4000.00 WHERE id_colaborador = 2;

-- visualizar a tabela os dados atualizados

SELECT * FROM tb_colaboradores;