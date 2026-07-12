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
