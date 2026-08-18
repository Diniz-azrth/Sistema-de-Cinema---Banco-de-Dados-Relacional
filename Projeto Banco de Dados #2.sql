--------------------------- Criando tabelas --------------------------

CREATE TABLE Filme (
	id_filme                         INTEGER         NOT NULL IDENTITY(1,1),
	fil_titulo                       VARCHAR(100)    NOT NULL,
	fil_duracao                      INTEGER         NOT NULL,
	fil_genero                       VARCHAR(50),
	fil_classificacao_indicativa     CHAR(2)         NOT NULL,

	CONSTRAINT Filme_PK PRIMARY KEY (id_filme)
);


CREATE TABLE Sala (
	id_sala         INTEGER       NOT NULL IDENTITY(1,1),
	numero_sala     INTEGER       NOT NULL,
	sa_capacidade   INTEGER       NOT NULL,
	tipo_sala       VARCHAR(20),
	sa_andar        INTEGER       NOT NULL,

	CONSTRAINT Sala_PK PRIMARY KEY (id_sala)
);


CREATE TABLE Cliente (
	id_cliente      INTEGER         NOT NULL IDENTITY(1,1),
	cli_nome        VARCHAR(50)     NOT NULL,
	cli_email       VARCHAR(100)    NOT NULL,
	cli_telefone    VARCHAR(20),

	CONSTRAINT Cliente_PK PRIMARY KEY (id_cliente)
);


CREATE TABLE Sessao (
	id_sessao        INTEGER     NOT NULL IDENTITY(1,1),
	id_filme         INTEGER     NOT NULL,
	id_sala          INTEGER     NOT NULL,
	se_horario       TIME        NOT NULL,
	se_data_sessao   DATE        NOT NULL,

	CONSTRAINT Sessao_PK PRIMARY KEY (id_sessao),
	CONSTRAINT Sessao_Filme_FK FOREIGN KEY (id_filme) REFERENCES Filme(id_filme),
	CONSTRAINT Sessao_Sala_FK FOREIGN KEY (id_sala) REFERENCES Sala(id_sala)
);


CREATE TABLE Ingresso (
	id_ingresso      INTEGER       NOT NULL IDENTITY(1,1),
	id_cliente       INTEGER       NOT NULL,
	id_sessao        INTEGER       NOT NULL,
	in_assento       VARCHAR(10),
	in_data_compra   DATE          NOT NULL,

	CONSTRAINT Ingresso_PK PRIMARY KEY (id_ingresso),
	CONSTRAINT Ingresso_Cliente_FK FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
	CONSTRAINT Ingresso_Sessao_FK FOREIGN KEY (id_sessao) REFERENCES Sessao(id_sessao),
	CONSTRAINT Ingresso_Assento_Unico UNIQUE (id_sessao, in_assento)
);


-------------------------- Populando tabelas -------------------------

INSERT INTO Filme (fil_titulo, fil_duracao, fil_genero, fil_classificacao_indicativa) VALUES
	('Matrix', 136, 'Ficção Científica', '14'), ('Trem-Bala', 126, 'Ação/Comédia', '16'),
	('Zumbilândia', 88, 'Comédia/Terror', '14'), ('Kick-Ass: Quebrando Tudo', 117, 'Ação', '18'),
	('Em Ritmo de Fuga', 113, 'Ação/Crime', '14'), ('O Esquadrão Suicida', 132, 'Ação/Ficção', '16'),
	('Poder Sem Limites', 84, 'Ficção Científica', '14'), ('Jumper', 88, 'Ação/Ficção', '12'),
	('Jogador Nº 1', 140, 'Ficção Científica', '12'), ('Scott Pilgrim contra o Mundo', 112, 'Ação/Comédia', '12'),
	('As Passageiras', 107, 'Suspense/Terror', '16'), ('Duna', 155, 'Ficção Científica/Aventura', '12'),
	('Sombras da Noite', 113, 'Comédia/Fantasia', '14');


INSERT INTO Sala (numero_sala, sa_capacidade, tipo_sala, sa_andar) VALUES
	(10, 100, '2D', 1), (9, 80, '3D', 1), (8, 150, 'IMAX', 2), (7, 50, 'VIP', 2),
	(6, 100, '2D', 1), (5, 80, '3D', 1), (4, 120, '4DX', 2), (3, 60, 'Premium', 3),
	(2, 100, '2D', 1), (1, 80, '3D', 1);


INSERT INTO Cliente (cli_nome, cli_email, cli_telefone) VALUES
	('João Silva', 'joao.silva@email.com', '11911112222'), ('Maria Oliveira', 'maria.oliveira@email.com', '11922223333'),
	('Carlos Souza', 'carlos.souza@email.com', '11933334444'), ('Ana Costa', 'ana.costa@email.com', '11944445555'),
	('Lucas Santos', 'lucas.santos@email.com', '11955556666'), ('Beatriz Lima', 'beatriz.lima@email.com', '11966667777'),
	('Ricardo Alves', 'ricardo.alves@email.com', '11977778888'), ('Fernanda Rocha', 'fernanda.rocha@email.com', '11988889999'),
	('Raven Diniz', 'raven.diniz@email.com', '11999990000'), ('Juliana Ferreira', 'juliana.ferreira@email.com', '11912345678'),
	('Felipe Barbosa', 'felipe.barbosa@email.com', '11923456789'), ('Patrícia Gomes', 'patricia.gomes@email.com', '11934567890'),
	('Bruno Martins', 'bruno.martins@email.com', '11945678901'), ('Camila Nunes', 'camila.nunes@email.com', '11956789012');


INSERT INTO Sessao (id_filme, id_sala, se_horario, se_data_sessao) VALUES
	(2, 6, '14:25', '2026-05-12'), (1, 7, '16:40', '2026-05-12'),
	(4, 8, '13:45', '2026-05-13'), (3, 9, '20:20', '2026-05-13'),
	(6, 10, '15:10', '2026-05-14'), (5, 9, '10:00', '2026-05-14'),
	(5, 8, '18:15', '2026-05-15'), (13, 7, '21:10', '2026-05-15'),
	(10, 6, '19:00', '2026-05-16'), (9, 5, '11:25', '2026-05-16'),
	(12, 4, '9:30', '2026-05-17'), (11, 3, '11:50', '2026-05-17'),
	(8, 2, '21:15', '2026-05-18'), (7, 1, '13:30', '2026-05-18');


INSERT INTO Ingresso (id_cliente, id_sessao, in_assento, in_data_compra) VALUES
	(5, 1, 'A1', '2026-05-10'), (6, 1, 'A2', '2026-05-10'), (11, 1, 'A3', '2026-05-10'),
	(5, 2, 'B1', '2026-05-10'), (7, 2, 'B2', '2026-05-10'), (3, 3, 'C5', '2026-05-11'),
	(14, 3, 'C6', '2026-05-11'), (13, 4, 'H1', '2026-05-11'), (12, 4, 'H2', '2026-05-11'),
	(11, 5, 'D10', '2026-05-12'), (10, 5, 'D11', '2026-05-12'), (9, 6, 'E4', '2026-05-12'),
	(8, 6, 'E5', '2026-05-12'), (7, 7, 'F1', '2026-05-13'), (6, 7, 'F2', '2026-05-13'),
	(5, 8, 'G8', '2026-05-13'), (4, 8, 'G9', '2026-05-13'), (3, 9, 'I3', '2026-05-14'),
	(2, 9, 'I4', '2026-05-14'), (1, 10, 'J1', '2026-05-14'), (2, 10, 'J2', '2026-05-14'),
	(3, 11, 'K5', '2026-05-15'), (4, 11, 'K6', '2026-05-15'), (5, 12, 'L1', '2026-05-15'),
	(6, 12, 'L2', '2026-05-15'), (7, 13, 'M10', '2026-05-16'), (8, 13, 'M11', '2026-05-16'),
	(9, 14, 'N4', '2026-05-16'), (10, 14, 'N5', '2026-05-16'), (11, 1, 'A4', '2026-05-10');


---------------------------- Criando Views ---------------------------

CREATE VIEW vw_filme AS
SELECT id_filme "ID Filme",
	   fil_titulo Título, 
	   fil_duracao Duração, 
	   fil_genero Gênero, 
	   fil_classificacao_indicativa "Classificação indicativa"
  FROM Filme;
	
CREATE VIEW vw_sala AS
SELECT id_sala "ID Sala",
	   numero_sala "Número da sala", 
	   sa_capacidade Capacidade, 
	   tipo_sala "Tipo de sala", 
	   sa_andar Andar
  FROM Sala;

CREATE VIEW vw_cliente AS
SELECT id_cliente "ID Cliente",
	   cli_nome Nome, 
	   cli_email Email, 
	   cli_telefone Telefone
  FROM Cliente;

CREATE VIEW vw_sessao AS
SELECT id_sessao "ID Sessão", 
	   id_filme "ID Filme", 
	   id_sala "ID Sala", 
	   se_horario "Horário da sessão", 
	   se_data_sessao "Data da sessão"
FROM Sessao;

CREATE VIEW vw_ingresso AS
SELECT id_ingresso "ID Ingresso", 
	   id_cliente "ID Cliente", 
	   id_sessao "ID Sessão", 
	   in_assento Assento, 
	   in_data_compra "Data da compra"
  FROM Ingresso;


SELECT * FROM vw_filme;
SELECT * FROM vw_sala;
SELECT * FROM vw_cliente;
SELECT * FROM vw_sessao;
SELECT * FROM vw_ingresso;


-------------------------  Consultas e JOINS -------------------------


-- 1. Quantos registros existem em cada tabela principal?

SELECT 'Filme' Tabela, COUNT(*) "Total de registros"  FROM Filme
UNION ALL
SELECT 'Sala', COUNT(*) FROM Sala
UNION ALL
SELECT 'Cliente', COUNT(*) FROM Cliente
UNION ALL
SELECT 'Sessao', COUNT(*) FROM Sessao
UNION ALL
SELECT 'Ingresso', COUNT(*) FROM Ingresso
ORDER BY "Total de registros" DESC;


-- 2. Selecionando dados para o Bilhete de Ingresso, ordenados pela hora e data da sessão.

SELECT cli.cli_nome "Nome do Cliente", 
       fil.fil_titulo Título, 
       sa.tipo_sala "Tipo de Ingresso", 
       fil.fil_classificacao_indicativa "Classificação indicativa", 
       sa.sa_andar Andar, 
       sa.numero_sala "Número da sala", 
       ing.in_assento "Assento",
       se.se_data_sessao "Data da sessão",
       se.se_horario "Horário da sessão"
  FROM Ingresso ing
INNER JOIN Cliente cli ON ing.id_cliente  = cli.id_cliente 
INNER JOIN Sessao se ON ing.id_sessao  = se.id_sessao 
INNER JOIN Filme fil ON se.id_filme  = fil.id_filme 
INNER JOIN Sala sa ON se.id_sala  = sa.id_sala 
ORDER BY se.se_data_sessao ASC, se.se_horario ASC;


-- 3. Qual/Quais Sessões tem a maior quantidade de ingressos vendidos?

SELECT se.id_sessao "ID Sessão",
       count(ing.id_sessao) "Ingressos vendidos",
	   fil.fil_titulo Título, 
	   se.se_data_sessao "Data da sessão",
	   se.se_horario "Horário da sessão"
  FROM Sessao se
  INNER JOIN Ingresso ing ON se.id_sessao = ing.id_sessao 
  INNER	JOIN Filme fil ON se.id_filme = fil.id_filme
  GROUP BY se.id_sessao,
           fil.fil_titulo,
           se.id_sala,
           se.se_horario,
           se.se_data_sessao
  HAVING COUNT(ing.id_sessao) = (
    SELECT MAX(ingressos.quantidade)
    FROM (
        SELECT COUNT(id_sessao) AS quantidade
        FROM Ingresso
        GROUP BY id_sessao
    	) ingressos
	);
 

-- 4. Quantos assentos ainda estão disponíveis em cada sessão?

SELECT se.id_sessao "ID Sessão",
       sa.sa_capacidade - count(ing.id_sessao) "Assentos disponíveis",
	   fil.fil_titulo Título, 
	   se.se_data_sessao "Data da sessão",
	   se.se_horario "Horário da sessão"
  FROM Sessao se
  INNER JOIN Ingresso ing ON se.id_sessao = ing.id_sessao 
  INNER JOIN Sala sa ON se.id_sala = sa.id_sala
  INNER	JOIN Filme fil ON se.id_filme = fil.id_filme
  GROUP BY se.id_sessao,
           sa.sa_capacidade,
	       fil.fil_titulo, 
	       se.se_data_sessao,
	       se.se_horario;


-- 5. Qual/Quais clientes compraram mais ingressos?

SELECT cli.id_cliente "ID Cliente",
       cli.cli_nome Nome,
       COUNT(ing.id_cliente) "Ingressos comprados"
FROM Cliente cli
INNER JOIN Ingresso ing ON cli.id_cliente = ing.id_cliente
GROUP BY cli.id_cliente, 
         cli.cli_nome
HAVING COUNT(ing.id_cliente) = (
    SELECT MAX(ingressos.quantidade)
    FROM (
        SELECT COUNT(id_cliente) AS quantidade
        FROM Ingresso
        GROUP BY id_cliente
    ) ingressos
)
ORDER BY  cli.cli_nome ASC;


-- 6. Quais filmes um adolescente de 14 anos está autorizado a assistir?

SELECT id_filme "ID Filme",
	   fil_titulo Título, 
	   fil_duracao Duração, 
	   fil_genero Gênero, 
	   fil_classificacao_indicativa "Classificação indicativa"
  FROM Filme
 WHERE fil_classificacao_indicativa IN ('L', '6', '10', '12', '14')
 ORDER BY fil_classificacao_indicativa ASC;


-- 7. Categorizando a duração dos filmes.

SELECT fil_titulo Título,
       fil_duracao Duração,
    CASE 
        WHEN fil_duracao <= 90 THEN 'Curto'
        WHEN fil_duracao <= 120 THEN 'Médio'
        WHEN fil_duracao <= 150 THEN 'Longo'
        ELSE 'Longo++' 
    END AS "Categoria de duração"
FROM Filme
ORDER BY fil_duracao;



