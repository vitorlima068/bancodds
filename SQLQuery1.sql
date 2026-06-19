CREATE DATABASE CLINICADB;
GO

USE CLINICADB;
GO

CREATE TABLE Especialidades (
IdEspecialidade INT IDENTITY(1,1) PRIMARY KEY,
NomeEspecialidade VARCHAR(100) NOT NULL,
SalaAtendimento VARCHAR(20) NOT NULL
);
GO

CREATE TABLE Medicos (
IdMedico INT IDENTITY(1,1) PRIMARY KEY,
NomeMedico VARCHAR(100) NOT NULL,
CRM VARCHAR(20) NOT NULL UNIQUE,
IdEspecialidade INT NOT NULL,
CONSTRAINT FK_Medicos_Especialidades
FOREIGN KEY (IdEspecialidade)
REFERENCES Especialidades(IdEspecialidade)
);
GO

INSERT INTO Especialidades (NomeEspecialidade, SalaAtendimento)
VALUES
('Cardiologia', 'Sala 101'),
('Pediatria', 'Sala 202');

INSERT INTO Medicos (NomeMedico, CRM, IdEspecialidade)
VALUES
('João Silva', 'CRM12345', 1),
('Maria Oliveira', 'CRM67890', 2),
('Carlos Santos', 'CRM54321', 1);
GO

SELECT
IdEspecialidade AS Codigo,
NomeEspecialidade AS Especialidade,
SalaAtendimento AS Sala
FROM Especialidades;

SELECT
IdMedico AS Codigo,
NomeMedico AS Nome_Medico,
CRM AS Registro_CRM,
IdEspecialidade AS Especialidade
FROM Medicos; 
