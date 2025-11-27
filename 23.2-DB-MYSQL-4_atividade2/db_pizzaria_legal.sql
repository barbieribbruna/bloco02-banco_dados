-- cria uma estrutura de banco de dados para uma pizzaria
CREATE DATABASE db_pizzaria_legal;

-- seleciona e usa db_pizzaria_legal nesse banco de dados
USE db_pizzaria_legal;

-- cria uma tabela chamada tb_categorias no banco de dados (com 3 atributos e com a chave primária para classificar as pizzas)
CREATE TABLE tb_categorias (
	id_categorias BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao_categoria VARCHAR(255) NOT NULL,								
    status_categoria ENUM('Ativa', 'Inativa', 'Pausada') DEFAULT 'Ativa'	-- campo que controla a categoria inteira, em tb_categorias, sobre o status da pizza na categoria 'x' (ex: Pizza Doce - pausada)
);

-- seleciona todas as colunas e todas as linhas da tabela tb_categorias
SELECT * FROM tb_categorias;

-- insere 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (nome_categoria, descricao_categoria, status_categoria) VALUES
('Tradicionais', 'Sabores clássicas mais pedidos!', 'Ativa'),
('Especiais', 'Pizzas com ingredientes diferenciados e combinações exclusivas!', 'Ativa'),
('Doces', 'Pizzas irresistíveis, voltadas para quem quer finalizar a refeição com um toque doce e especial!', 'Ativa'),
('Vegetarianas', 'Pizzas sem carne, com vegetais selecionados!', 'Pausada'),
('Premium', 'Sabores gourmet com ingredientes de alta qualidade!', 'Inativa');

-- seleciona todas as colunas e todas as linhas da tabela tb_categorias
SELECT * FROM tb_categorias;

-- cria uma tabela chamada tb_pizzas no banco de dados (com 1 chave primária, 4 atributos e uma chave estrangeira)
CREATE TABLE tb_pizzas (
	id_pizzas BIGINT AUTO_INCREMENT PRIMARY KEY,
    
    nome_pizza VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    preco DECIMAL(10,2) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    
    categoria_id BIGINT NOT NULL,											-- campo que armazena a classe da pizza (id), puxada da tabela tb_categorias
    status_categoria ENUM('Ativa', 'Inativa', 'Pausada') DEFAULT 'Ativa',	-- campo que controla uma pizza específica dentro de tb_pizzas
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id_categorias)		-- define categoria_id como chave estrangeira ligada ao id_categorias da tabela tb_categorias
);

-- seleciona todas as colunas e todas as linhas da tabela tb_pizzas
SELECT * FROM tb_pizzas;

INSERT INTO tb_pizzas (nome_pizza, descricao, preco, tamanho, categoria_id, status_categoria) VALUES
('Margherita', 'Clássica para quem ama sabor sem exageros.', 32.90, 'M', 1, 'Ativa'),
('Calabresa', 'Uma das mais pedidas.', 38.50, 'G', 1, 'Inativa'),
('Frango com Catupiry', 'Combinação cremosa e irresistível.', 45.00, 'G', 2, 'Ativa'),
('Quatro Queijos', 'Mistura perfeita de queijos selecionados.', 47.90, 'M', 2, 'Ativa'),
('Chocolate', 'Uma mistura doce e intensa.', 36.00, 'M', 3, 'Ativa'),
('Banana Caramelizada', 'Doçura na medida certa: banana assada e caramelo suave..', 34.50, 'M', 3, 'Ativa'),
('Veggie Mix', 'Diversos vegetais frescos em perfeita harmonia.', 42.00, 'G', 4, 'Pausada'),
('Trufada Premium', 'Sabor sofisticado com toque gourmet.', 68.00, 'G', 5, 'Ativa');

-- seleciona todas as colunas e todas as linhas da tabela tb_pizzas
SELECT * FROM tb_pizzas;

-- seleciona todas as pizzas com preço acima de R$ 45,00
SELECT * FROM tb_pizzas WHERE preco > 45.00;

-- extra: seleciona o status_categoria de tb_categorias e retorna a respectiva categoria tida como 'Pausada'
SELECT * FROM tb_categorias WHERE status_categoria = 'Pausada'; 

-- seleciona todas as pizzas com preço entre R$ 50,00 e R$ 10,00
SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

-- LIKE faz buscas por padrões em textos e localiza registros que contenham, comecem e/ou terminam com caractere 'x'
SELECT * FROM tb_pizzas WHERE nome_pizza LIKE '%M%';	-- contenham, comecem ou termina com a letra 'M',

SELECT * FROM tb_pizzas WHERE nome_pizza LIKE 'M%';		-- comecem com o caractere 'M'

SELECT * FROM tb_pizzas WHERE nome_pizza LIKE '%M';		-- terminam com o caractere 'M'

SELECT * FROM tb_pizzas WHERE nome_pizza LIKE '_M%';	-- tem o 'M' como segundo caractere

-- seleciona e une os dados da tabela tb_pizzas com os dados da tabela tb_categorias
SELECT													-- é boa prática colocar o nome da tabela antes do atributo respectivo, para melhor identificação
    tb_pizzas.nome_pizza,
    tb_pizzas.preco,
    tb_pizzas.tamanho,
    tb_categorias.nome_categoria,
    tb_categorias.status_categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id_categorias;

-- seleciona e une os dados da tabela tb_pizzas com os dados da tabela tb_categorias, mas traz apenas as pizzas de uma categoria em específico
SELECT 
    tb_pizzas.nome_pizza,
    tb_pizzas.preco,
    tb_pizzas.tamanho,
    tb_categorias.nome_categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id_categorias
WHERE tb_categorias.nome_categoria = 'Doces';