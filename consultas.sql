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
