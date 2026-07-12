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


