USE Projetos;

INSERT INTO Users(Nome, Username, Senha, Email)
VALUES
('João', 'TI_joao', '123mudar', 'joao@empresa.com')

INSERT INTO Projects(Nome, Descricao, DataProj)
VALUES
('Atualização de Sistemas', 'Modificação de Sistemas Operacionais nos PCs', '12/09/2014')

SELECT * FROM Projects
SELECT * FROM Users
SELECT * FROM User_Projects

--Ex1 JOIN
SELECT us.ID, us.Nome, us.Email,
	ps.ID, ps.Nome, ps.Descricao, ps.DataProj
FROM Users us INNER JOIN User_Projects up
ON us.ID = up.ID_User
INNER JOIN Projects ps
ON up.ID_Project = ps.ID
WHERE ps.Nome = 'Re-folha'

--Ex2 JOIN
SELECT ps.Nome
FROM Projects ps LEFT OUTER JOIN User_Projects up
ON ps.ID = up.ID_Project
WHERE up.ID_User IS NULL

--Ex3 JOIN
SELECT us.nome
FROM Users us LEFT OUTER JOIN User_Projects up
ON us.ID = up.ID_User
WHERE up.ID_Project IS NULL

--Ex1 AGREGAÇÃO
SELECT COUNT(ps.ID) as qty_projects_no_users
FROM Projects ps LEFT OUTER JOIN User_Projects up
ON ps.ID = up.ID_Project
WHERE up.ID_User IS NULL

--Ex2 AGREGAÇÃO
SELECT ps.ID, ps.Nome, COUNT(ps.ID) as qty_projects_users
FROM Projects ps INNER JOIN User_Projects up
ON ps.ID = up.ID_Project
GROUP BY ps.ID, ps.Nome
ORDER BY ps.Nome ASC

