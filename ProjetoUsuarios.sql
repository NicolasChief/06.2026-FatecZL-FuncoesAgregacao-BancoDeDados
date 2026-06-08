DROP DATABASE ProjetosUsuarios

CREATE DATABASE ProjetosUsuarios
GO

USE ProjetosUsuarios
GO

CREATE TABLE Project(
ID INT NOT NULL IDENTITY(10001, 1),
nome VARCHAR(45) NOT NULL,
descricao VARCHAR(45) NULL,
date DATE NOT NULL CHECK(date > '01/09/2014')

PRIMARY KEY(ID)

)
GO

CREATE TABLE Users(
ID INT NOT NULL IDENTITY(1, 1),
nome VARCHAR(45) NOT NULL,
username VARCHAR(45) NOT NULL,-- UNIQUE,
password VARCHAR(45) NOT NULL DEFAULT('123mudar'),
email VARCHAR(45) NOT NULL

PRIMARY KEY(ID)

)
GO

CREATE TABLE usersProjects(

usersID INT NOT NULL,
projectsID INT NOT NULL

PRIMARY KEY(usersID, projectsID)
FOREIGN KEY(usersID) REFERENCES Users(ID),
FOREIGN KEY(projectsID) REFERENCES Project(ID)

)
GO

ALTER TABLE Users ALTER COLUMN username VARCHAR(10)
ALTER TABLE Users ALTER COLUMN password VARCHAR(8)

INSERT INTO Users (nome, username, password, email) VALUES
('Maria', 'Rh_maria', '123mudar', 'maria@empresa.com'),
('Paulo', 'Ti_paulo', '123@456', 'paulo@empresa.com'),
('Ana', 'Rh_ana', '123mudar', 'ana@empresa.com'),
('Clara', 'Ti_clara', '123mudar', 'clara@empresa.com'),
('Aparecido', 'Rh_apareci', '55@!cido', 'aparecido@empresa.com')
GO

INSERT INTO Project (nome, descricao, date) VALUES
('Re-folha', 'Refatoração das Folhas', '05/09/2014'),
('Manutenção PCs', 'Manutenção PCs', '06/09/2014'),
('Auditoria', NULL, '07/09/2014')
GO

INSERT INTO usersProjects VALUES
(1, 10001),
(5, 10001),
(3, 10003),
(4, 10002),
(2, 10002)
GO

UPDATE Project
SET date = '12/09/2014'
WHERE nome = 'Manutenção PCs'
SELECT *
FROM Project

UPDATE Users
SET username = 'Rh_cido'
WHERE nome = 'Aparecido'
SELECT *
FROM Users

UPDATE Users
SET password = '888@*'
WHERE username = 'Rh_maria' AND password = '123mudar'
SELECT *
FROM Users

DELETE FROM usersProjects
WHERE projectsID = 10002 AND usersID = 2
SELECT *
FROM usersProjects

INSERT INTO Users (nome, username, password, email) VALUES
('João', 'Ti_joao', '123mudar', 'joao@empresa.com')
GO

INSERT INTO Project (nome, descricao, date) VALUES
('Atualização de Sistemas', 'Modificação de Sistemas Operacionais nos PCs', '12/09/2014')
GO

SELECT COUNT(*) AS projetosVazios
FROM Project pj
WHERE pj.ID NOT IN (
	SELECT pu.projectsID
	FROM usersProjects pu
)

SELECT pj.ID, pj.nome, COUNT(us.ID) AS projetosCheios
FROM Project pj, Users us, usersProjects pu
WHERE pu.projectsID = pj.ID AND pu.usersID = us.ID
GROUP BY pj.ID, pj.nome
ORDER BY pj.nome ASC