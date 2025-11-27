-- cria uma estrutura de banco de dados para um game online
CREATE DATABASE db_generation_game_online;

-- seleciona e usa db_generation_game_online nesse banco de dados
USE db_generation_game_online;

-- cria uma tabela chamada tb_classes no banco de dados (com 3 atributos e com a chave primária para classificar os personagens)
CREATE TABLE tb_classes (
	id_classes BIGINT AUTO_INCREMENT PRIMARY KEY,					-- campo numérico grande, que incrementa automaticamente e é a chave primária da tabela
    tipo_personagem VARCHAR(50) NOT NULL,							-- campo obrigatório com texto de até 50 caracteres
    mundo_principal VARCHAR(50) NOT NULL,							-- campo obrigatório com texto de até 50 caracteres
    power_up VARCHAR(50) NOT NULL									-- campo obrigatório com texto de até 50 caracteres
);

-- seleciona todas as colunas e todas as linhas da tabela tb_classes
SELECT * FROM tb_classes;

-- insere 5 registros na tabela tb_classes
INSERT INTO tb_classes (tipo_personagem, mundo_principal, power_up) VALUE
('Herói', 'Yoshi''s Island', 'Cape Feather'),
('Princesa', 'Donut Plains', 'Fire Flower'),
('Companheiro', 'Yoshi''s Island', 'Yoshi Colorido'),
('Chefão', 'Valley of Bowser', 'Nenhum'),
('Inimigo', 'Vários Mundos', 'Nenhum');

-- seleciona todas as colunas e todas as linhas da tabela tb_classes
SELECT * FROM tb_classes;

-- cria uma tabela chamada tb_personagens no banco de dados (com 1 chave primária, 4 atributos e uma chave estrangeira)
CREATE TABLE tb_personagens (
	id_personagens BIGINT AUTO_INCREMENT PRIMARY KEY,					-- identifica cada personagem de forma única dentro de tb_personagens, incrementando à medida que é criado um novo atributo
    
    nome_personagem VARCHAR(50) NOT NULL,								-- campo obrigatório com nome do personagem com texto de até 50 caracteres
    poder_ataque INT NOT NULL,											-- campo numérico obrigatório para o valor de ataque
    poder_defesa INT NOT NULL,											-- campo numérico obrigatório para o valor de defesa
    mundo_atual VARCHAR(50) NOT NULL,									-- campo obrigatório com mundo atual do personagem com texto de até 50 caracteres
    
    classe_id BIGINT NOT NULL,											-- campo que armazena a classe do personagem (id), puxada da tabela tb_classes											
    
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id_classes)			-- informa ao banco de dados que classe_id é uma chave estrangeira, obrigando esse campo a usar somente valores que existam na coluna id_classes da tabela tb_classes
);

-- seleciona todas as colunas e todas as linhas da tabela tb_personagens
SELECT * FROM tb_personagens;

-- insere 8 registros na tabela tb_personagens
INSERT INTO tb_personagens (nome_personagem, poder_ataque, poder_defesa, mundo_atual, classe_id) VALUES
('Mario', 2600, 1900, 'Yoshi''s Island', 1),
('Luigi', 2400, 1800, 'Donut Plains', 1),
('Princess Peach', 1800, 1700, 'Twin Bridges', 2),
('Yoshi', 2100, 2000, 'Yoshi''s Island', 3),
('Bowser', 3500, 3000, 'Valley of Bowser', 4),
('Koopa Troopa', 1600, 1400, 'Vanilla Dome', 5),
('Boo Buddies', 1500, 1200, 'Forest of Illusion', 5),
('Magikoopa', 2300, 1000, 'Chocolate Island', 5);

-- seleciona todas as colunas e todas as linhas da tabela tb_personagens
SELECT * FROM tb_personagens;

-- seleciona todos os personagens cujo poder de ataque seja maior do que 2000
SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

-- seleciona todos os personagens cujo poder de defesa esteja no intervalo entre 1000 e 2000
SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

-- LIKE é o operador de busca por padrão textual | %C% procura a letra 'C' (sem diferenciação se maiúscula ou minúscula) em qualquer posição do nome
SELECT * FROM tb_personagens WHERE nome_personagem LIKE '%C%';

-- consulta INNER JOIN, unindo os dados da tabela tb_classes com os dados da tabela tb_personagens
SELECT																	
	tb_personagens.nome_personagem,										-- coluna da tb_personagens
    tb_classes.tipo_personagem,											-- coluna da tb_classes
    tb_classes.mundo_principal,											-- coluna da tb_classes
    tb_personagens.mundo_atual,											-- coluna da tb_personagens
    tb_classes.power_up,												-- coluna da tb_classes
    tb_personagens.poder_ataque,										-- coluna da tb_personagens
    tb_personagens.poder_defesa											-- coluna da tb_personagens    
FROM tb_classes															-- no caso de INNER JOIN, não importa de onde vem (poderia ser tb_personagens)
INNER JOIN tb_personagens												-- no caso de INNER JOIN, não importa para onde vai (poderia ser tb_classes)
ON tb_personagens.classe_id = tb_classes.id_classes;					-- essa condição do JOIN (ON), obrigatoriamente precisa ser chave estrangeira (FK - classe_id (FK) e chave primária (PK - id_classes)

-- a consula INNER JOIN, de todas as colunas, de ambas as tabelas, também poderia ser da seguinte forma
SELECT *																-- apesar disso, mostra até dados que não serão analisados, então não convém apresentar assim
FROM tb_classes
INNER JOIN tb_personagens
ON tb_personagens.classe_id = tb_classes.id_classes;

-- consulta INNER JOIN, unindo os dados da tabela tb_classes com os dados da tabela tb_personagens, com personagens de uma classe específica
SELECT																	
	tb_personagens.nome_personagem,										-- coluna da tb_personagens
    tb_classes.tipo_personagem,											-- coluna da tb_classes
    tb_classes.mundo_principal,											-- coluna da tb_classes
    tb_personagens.mundo_atual,											-- coluna da tb_personagens
    tb_classes.power_up,												-- coluna da tb_classes
    tb_personagens.poder_ataque,										-- coluna da tb_personagens
    tb_personagens.poder_defesa											-- coluna da tb_personagens    
FROM tb_classes															-- no caso de INNER JOIN, não importa de onde vem (poderia ser tb_personagens)
INNER JOIN tb_personagens												-- no caso de INNER JOIN, não importa para onde vai (poderia ser tb_classes)
ON tb_personagens.classe_id = tb_classes.id_classes						-- essa condição do JOIN (ON), obrigatoriamente precisa ser chave estrangeira (FK - classe_id (FK) e chave primária (PK - id_classes)
WHERE tb_classes.tipo_personagem = 'Herói';