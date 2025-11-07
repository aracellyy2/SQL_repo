--PRACTICA DE DDL
CREATE DATABASE Practica
GO

USE Practica
GO

CREATE TABLE Juez
(
	CodigoJuez INT,
    Nombres NVARCHAR(30)  NOT NULL,
    Apellidos NVARCHAR(30)  NOT NULL,
    Sexo CHAR(1)
	COLLATE Modern_Spanish_CS_AI NOT NULL,
    Estado CHAR(1) NOT NULL,
    CONSTRAINT PK_Juez PRIMARY KEY CLUSTERED (CodigoJuez ASC),
    CONSTRAINT CK_Juez_Sexo CHECK (Sexo IN ('F','M')),
    CONSTRAINT CK_Juez_Estado CHECK (Estado IN ('0','1'))
)
GO

CREATE TABLE CausaJudicial
(
	CodigoCausa INT IDENTITY(1, 1),
	Causa NVARCHAR(30) NOT NULL,
	CONSTRAINT PK_Causa PRIMARY KEY CLUSTERED (CodigoCausa ASC)

)
Go

CREATE TABLE Caso
(
	CasoNum INT,
	Fecha DATE NOT NULL,
	Estado BIT NOT NULL,
	CodigoJuez INT,
	CodigoCausa INT,
	CONSTRAINT PK_Caso PRIMARY KEY CLUSTERED (CasoNum ASC),
	CONSTRAINT FK_Juez FOREIGN KEY (CodigoJuez) REFERENCES Juez (CodigoJuez),
	CONSTRAINT FK_Causa FOREIGN KEY (CodigoCausa) REFERENCES CausaJudicial (CodigoCausa)
)
GO

--Para alterar la tabla primero eliminamos las dependencias
ALTER TABLE Juez DROP CONSTRAINT CK_Juez_Estado
GO

--Cambiamos el tipo de columna
ALTER TABLE Juez ALTER COLUMN Estado bit
GO

--Creación de INDEX
CREATE INDEX IX_Juez_Nombre ON Juez (Nombres, Apellidos)
GO

--Uso de DROP
DROP TABLE Juez
GO

----------------------------------------PRACTICA DE DML------------------------------------------------

--Inserciones de ejemplo
INSERT INTO Juez (CodigoJuez, Nombres, Apellidos, Sexo, Estado) VALUES
(1, N'Ana', N'Gómez', 'F', 1),
(2, N'Carlos', N'Ramírez', 'M', 1),
(3, N'Lucía', N'Fernández', 'F', 0),
(4, N'Javier', N'Pérez', 'M', 1),
(5, N'María', N'Lozano', 'F', 1),
(6, N'Andrés', N'Morales', 'M', 0),
(7, N'Sofía', N'Hernández', 'F', 1),
(8, N'Raúl', N'Serrano', 'M', 1),
(9, N'Daniela', N'Castro', 'F', 0),
(10,N'Felipe', N'Navarro', 'M', 1);
GO

INSERT INTO Juez VALUES (8, 'Angel Gabriel', 'Morales', 'F', '1')
INSERT INTO Juez VALUES (10, 'Martha María', 'Lopez Ruiz', 'F', '1')
INSERT INTO Juez VALUES (26, 'Emma', 'Castro Martinez', 'F', '1')
INSERT INTO Juez VALUES (88, 'Lucas Mateo', 'Guianni', 'M', '0')
INSERT INTO Juez VALUES (46, 'Carmen', 'Gutierrez Alvarez', 'F', '1')
INSERT INTO Juez VALUES (145, 'Gonzalo', 'Talavera Barrio', 'M', '1')
INSERT INTO Juez VALUES (167, 'Ada Catalina', 'Villavicencio', 'F', '0')
INSERT INTO Juez VALUES (543, 'Carlos Gustavo', 'Zepeda', 'M', '1')
INSERT INTO Juez VALUES (578, 'Helen Carlota', 'Perez', 'F', '1')
GO

INSERT INTO Caso (CasoNum, Fecha, Estado, CodigoJuez, CodigoCausa) VALUES
(57, '2018-11-16', 0, 46, 10),
(108, '2018-12-02', 1, 578, 7),
(125, '2019-01-07', 1, 578, 1),
(145, '2020-01-08', 1, 46, 2),
(155, '2019-01-15', 0, 145, 5),
(157, '2019-04-15', 1, 8, 7),
(160, '2019-04-15', 1, 8, 2),
(177, '2019-10-27', 1, 145, 1),
(210, '2020-01-12', 1, 46, 10),
(212, '2020-01-12', 0, 8, 2),
(222, '2020-05-23', 1, 46, 10)
GO

--Registrar en la tabla CausaJudicial
INSERT INTO CausaJudicial (Causa) VALUES ('Pension alimenticia')
INSERT INTO CausaJudicial (Causa) VALUES ('Registro de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Cese de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Pension alimenticia')
INSERT INTO CausaJudicial (Causa) VALUES ('Registro de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Cese de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Pension alimenticia')
INSERT INTO CausaJudicial (Causa) VALUES ('Registro de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Cese de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Pension alimenticia')
INSERT INTO CausaJudicial (Causa) VALUES ('Registro de convivencia')
INSERT INTO CausaJudicial (Causa) VALUES ('Cese de convivencia')
GO 

--DELETE
DELETE FROM Juez WHERE Estado = 0
GO

DELETE FROM Juez WHERE Sexo = 'F' AND CodigoJuez < 20
GO

DELETE FROM Juez 
GO

--UPDATE
UPDATE Juez SET Sexo = 'M' WHERE CodigoJuez=8
GO

--SELECT
SELECT * FROM Juez
GO

SELECT Nombres, Apellidos FROM Juez
GO

SELECT * FROM Juez WHERE Sexo = 'M'
GO

SELECT Nombres + ' ' + Apellidos AS NombreCompleto
FROM Juez WHERE Nombres LIKE 'C%'
GO

SELECT Nombres, Apellidos FROM Juez
ORDER BY Nombres, Apellidos
GO

SELECT Nombres + ' ' + Apellidos AS NombreCompleto
FROM Juez
ORDER BY Nombres, Apellidos
GO

SELECT CasoNum, Fecha, Estado, CodigoCausa FROM Caso
WHERE CodigoCausa IN (5, 6, 7, 8)
GO

SELECT Sexo, COUNT (*) AS Cant_X_Sexo From Juez
GROUP BY Sexo
GO

SELECT CodigoJuez, COUNT (*) AS Casos_Juez
FROM Caso
GROUP BY CodigoJuez
ORDER BY Casos_Juez DESC
GO

SELECT CodigoJuez, COUNT (*) AS Casos_Juez
FROM Caso
GROUP BY CodigoJuez
HAVING COUNT(*) > 2
ORDER BY Casos_Juez
GO

--Creacion de vista
CREATE VIEW CasosJueces
AS
SELECT CodigoJuez, COUNT(*) AS CasosJueces
FROM Caso
GROUP BY CodigoJuez
GO

SELECT CodigoJuez, CasosJueces
FROM CasosJueces
ORDER BY CasosJueces DESC
GO

SELECT CodigoJuez, CasosJueces
FROM CasosJueces
WHERE CasosJueces > 2
ORDER BY CasosJueces
GO