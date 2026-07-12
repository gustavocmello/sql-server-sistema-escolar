CREATE DATABASE EscolaDB;
GO

USE EscolaDB;
GO

CREATE TABLE Alunos(
    IdAluno INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Idade INT,
    Cidade VARCHAR(50)
);

CREATE TABLE Cursos(
    IdCurso INT IDENTITY(1,1) PRIMARY KEY,
    NomeCurso VARCHAR(100) NOT NULL,
    CargaHoraria INT
);

CREATE TABLE Matriculas(
    IdMatricula INT IDENTITY(1,1) PRIMARY KEY,
    IdAluno INT,
    IdCurso INT,
    DataMatricula DATE,

    FOREIGN KEY(IdAluno) REFERENCES Alunos(IdAluno),
    FOREIGN KEY(IdCurso) REFERENCES Cursos(IdCurso)
);

USE EscolaDB;

INSERT INTO Alunos (Nome, Idade, Cidade)
VALUES
('Gustavo',20,'Osasco'),
('Maria',21,'São Paulo'),
('Lucas',19,'Barueri'),
('Fernanda',22,'Osasco'),
('João',20,'Carapicuíba');

INSERT INTO Cursos (NomeCurso, CargaHoraria)
VALUES
('Python',40),
('Java',80),
('SQL Server',60),
('Power BI',30);

INSERT INTO Matriculas (IdAluno, IdCurso, DataMatricula)
VALUES
(1,1,'2026-07-01'),
(1,3,'2026-07-02'),
(2,2,'2026-07-03'),
(3,4,'2026-07-05'),
(4,3,'2026-07-06'),
(5,2,'2026-07-07');


USE EscolaDB;

-- Todos os alunos
SELECT * FROM Alunos;

-- Todos os cursos
SELECT * FROM Cursos;

-- Alunos com seus cursos
SELECT
A.Nome,
C.NomeCurso,
M.DataMatricula
FROM Matriculas M
INNER JOIN Alunos A
ON A.IdAluno = M.IdAluno
INNER JOIN Cursos C
ON C.IdCurso = M.IdCurso;

-- Quantidade de alunos por curso
SELECT
C.NomeCurso,
COUNT(*) AS QuantidadeAlunos
FROM Matriculas M
INNER JOIN Cursos C
ON C.IdCurso=M.IdCurso
GROUP BY C.NomeCurso;

-- Cursos ordenados
SELECT *
FROM Cursos
ORDER BY NomeCurso;

-- Atualizar idade
UPDATE Alunos
SET Idade=21
WHERE IdAluno=1;

-- Excluir aluno
DELETE FROM Alunos
WHERE IdAluno=5;
