-- cria uma estrutura de banco de dados para uma plataforma de cursos online
CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

-- cria a tabela tb_categorias com atributos e chave primária
CREATE TABLE tb_categorias (
	id_categorias INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL,
    descricao_categoria VARCHAR(255),
    status_categoria ENUM('Ativa', 'Inativa', 'Pausada') DEFAULT 'Ativa'
);

-- cria a tabela tb_cursos
CREATE TABLE tb_cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,                         
    nome_curso VARCHAR(150) NOT NULL,                               
    descricao VARCHAR(255),                                          
    carga_horaria INT NOT NULL,                                      
    preco DECIMAL(10,2) NOT NULL,                                    
    categoria_id INT NOT NULL,													-- chave estrangeira                                       
    status_curso ENUM('Ativo', 'Inativo', 'Pausado') DEFAULT 'Ativo',           
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id_categorias) 
);

-- insere registros em tb_categorias
INSERT INTO tb_categorias (nome_categoria, descricao_categoria, status_categoria) VALUES
('Front-end', 'Cursos focados em interfaces, estilização e interação do usuário.', 'Ativa'),
('Back-end', 'Cursos voltados para lógica, APIs, servidores e regras de negócio.', 'Ativa'),
('Banco de Dados', 'Conteúdos sobre SQL, modelagem, consultas e administração de dados.', 'Ativa'),
('IA Generativa', 'Cursos sobre modelos de IA, automação e geração de conteúdo com IA.', 'Ativa'),
('Desenvolvimento Pessoal', 'Conteúdos sobre organização, comunicação, produtividade e soft skills.', 'Ativa');

-- seleciona todas as colunas e todas as linhas da tabela tb_categorias
SELECT * FROM tb_categorias;

-- insere registros em tb_cursos (com FK categoria_id preenchida)
INSERT INTO tb_cursos (nome_curso, descricao, carga_horaria, preco, categoria_id, status_curso) VALUES
('HTML e CSS na Prática', 'Aprenda a estruturar e estilizar páginas web com HTML5 e CSS3.', 20, 350.00, 1, 'Ativo'),
('JavaScript Completo', 'Domine JavaScript moderno para desenvolvimento front-end.', 40, 750.00, 1, 'Ativo'),
('Java para Iniciantes', 'Fundamentos da linguagem Java e desenvolvimento back-end.', 45, 820.00, 2, 'Pausado'),
('APIs REST com Node.js', 'Criação de APIs completas com Express, JWT e banco de dados.', 35, 480.00, 2, 'Inativo'),
('SQL Essencial', 'Aprenda consultas, joins, filtros e modelagem relacional.', 30, 420.00, 3, 'Ativo'),
('MySQL Profissional', 'Procedures, triggers, views, otimização e modelagem avançada.', 50, 930.00, 3, 'Ativo'),
('IA Generativa para Iniciantes', 'Fundamentos da IA generativa e aplicações práticas.', 20, 510.00, 4, 'Ativo'),
('Prompt Engineering Avançado', 'Crie prompts profissionais para automação com IA.', 15, 680.00, 4, 'Ativo'),
('Comunicação Assertiva', 'Desenvolva comunicação clara e relacionamentos eficazes.', 10, 260.00, 5, 'Ativo'),
('Gestão do Tempo e Produtividade', 'Organize sua rotina com técnicas modernas de produtividade.', 12, 390.00, 5, 'Ativo');

-- seleciona todas as colunas e todas as linhas da tabela tb_cursos
SELECT * FROM tb_cursos;

-- seleciona os cursos com valor maior do que R$ 500,00
SELECT * FROM tb_cursos WHERE preco > 500.00;

-- seleciona os cursos com valor entre R$ 600,00 e R$1.000,00
SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

-- seleciona os cursos que têm a letra "J" no nome (tanto faz se maiúscula ou minúscula)
SELECT * FROM tb_cursos WHERE nome_curso LIKE '%J%';

-- seleciona e une dos dados de ambas as tabelas
SELECT 
    tb_cursos.id_curso,
    tb_cursos.nome_curso,
    tb_cursos.preco,
    tb_cursos.carga_horaria,
    tb_cursos.status_curso,
    tb_categorias.id_categorias,
    tb_categorias.nome_categoria,
    tb_categorias.status_categoria
FROM tb_cursos
INNER JOIN tb_categorias
ON tb_cursos.categoria_id = tb_categorias.id_categorias;

-- seleciona e filtra dos dados por categoria específica
SELECT 
    tb_cursos.id_curso,
    tb_cursos.nome_curso,
    tb_cursos.preco,
    tb_cursos.carga_horaria,
    tb_cursos.status_curso,
    tb_categorias.nome_categoria
FROM tb_cursos
INNER JOIN tb_categorias
ON tb_cursos.categoria_id = tb_categorias.id_categorias
WHERE tb_categorias.nome_categoria = 'Banco de Dados';
