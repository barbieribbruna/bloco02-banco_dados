-- criar um banco de dados de registro de estudantes de uma escola

CREATE DATABASE db_registro_escolar;

-- a partir desse ponto, todos os comandos serão executados dentro do banco de dados db_registro_escolar

USE db_registro_escolar;

-- criar a tabela de estudantes com 5 atributos relevantes

CREATE TABLE tb_estudantes (
	id_estudante INT AUTO_INCREMENT PRIMARY KEY,						-- identificador único que autoincrementa
    nome VARCHAR(100) NOT NULL,											-- nome do estudante, que não pode ser vazio
    idade INT NOT NULL,													-- idade do estudante, que não pode ser vazio
    turma VARCHAR(20) NOT NULL,											-- turma do estudante, que não pode ser vazio
    nota DECIMAL(3,1) NOT NULL											-- nota do estudante com 3 dígitos, sendo apenas 1 depois da vírgula; e não pode ser vazio
);

-- inserir dados na tabela com, no mínimo, 8 dados/registros, com notas maiores do que 7.0 e menores do que 7.0

INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES
('Mars Victorinus', 14, '8A', 8.5),
('Apollo Marcellus', 15, '9B', 6.2),
('Minerva Faustina', 13, '7A', 9.0),
('Flora Cornelia', 14, '8B', 5.8),
('Nox Severiana', 15, '9A', 7.3),
('Sol Invictus', 13, '7A', 4.9),
('Roma Invicta', 14, '8A', 7.8),
('Vespasianus Germanicus', 15, '9B', 6.5);

-- visualizar a tabela com os dados

SELECT * FROM tb_estudantes;

-- selecionar, na tabela, os alunos com nota maior do que 7.0

SELECT * FROM tb_estudantes WHERE nota > 7.0;

-- selecionar, na tabela, os alunos com nota menor do que 7.0

SELECT * FROM tb_estudantes WHERE nota < 7.0;

-- atualizar um registro da tabela por meio de uma query de atualização

UPDATE tb_estudantes SET turma = '9A' WHERE id_estudante = 2;

-- visualizar a tabela após a atualização do dado de mudança de turma do id_estudante = 2 ('9B' > '9A')

SELECT * FROM tb_estudantes;








