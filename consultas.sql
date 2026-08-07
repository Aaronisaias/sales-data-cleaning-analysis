CREATE TABLE Ventas_datos (
ID_Ventas INT PRIMARY KEY IDENTITY(1,1),
Cliente VARCHAR(200),
Region VARCHAR(100),
Monto_Venta FLOAT,
Cantidad_Unidades INT,
Metodo_Pago VARCHAR(200),
Fecha_Transaccion VARCHAR(150)
)

CREATE TABLE dbo.Clientes (
ID_clientes INT PRIMARY KEY IDENTITY(1,1),
Nombre VARCHAR(50),
Apellido VARCHAR(50),
)

CREATE TABLE dbo.Region (
ID_region INT PRIMARY KEY IDENTITY(1,1),
Region VARCHAR(20),
Fecha_Transaccion VARCHAR(100)
)

CREATE TABLE dbo.Monto (
ID_monto INT PRIMARY KEY IDENTITY(1,1),
Monto_Venta FLOAT,
Cantidad_Unidades INT
)

CREATE TABLE dbo.Metodo_Pago (
ID_metodo INT PRIMARY KEY IDENTITY(1,1),
Metodo VARCHAR(30)
)

INSERT INTO dbo.Clientes (Nombre, Apellido)
SELECT Cliente, Cliente
FROM dbo.Ventas_datos;

INSERT INTO dbo.Metodo_Pago (Metodo)
SELECT Metodo_Pago
FROM dbo.Ventas_datos;

INSERT INTO dbo.Monto (Monto_Venta, Cantidad_Unidades)
SELECT Monto_Venta, Cantidad_Unidades
FROM dbo.Ventas_datos;

INSERT INTO dbo.Region (Region, Fecha_Transaccion)
SELECT Region, Fecha_Transaccion
FROM dbo.Ventas_datos;

ALTER TABLE dbo.Clientes
ADD ID_metodo INT;

ALTER TABLE dbo.Clientes
ADD CONSTRAINT FK_ID_metodo
FOREIGN KEY (ID_metodo) REFERENCES dbo.Metodo_Pago(ID_metodo)

ALTER TABLE dbo.Clientes
ADD ID_monto INT;

ALTER TABLE dbo.Clientes
ADD CONSTRAINT FK_ID_monto
FOREIGN KEY (ID_monto) REFERENCES dbo.Monto(ID_monto)

ALTER TABLE dbo.Clientes
ADD ID_region INT;

ALTER TABLE dbo.Clientes
ADD CONSTRAINT FK_ID_region
FOREIGN KEY (ID_region) REFERENCES dbo.Region(ID_region)

ALTER TABLE dbo.Metodo_Pago
ADD ID_clientes INT;

ALTER TABLE dbo.Metodo_Pago
ADD CONSTRAINT FK_ID_clientes
FOREIGN KEY (ID_clientes) REFERENCES dbo.Clientes(ID_clientes)

ALTER TABLE dbo.Monto
ADD ID_clientes INT;

ALTER TABLE dbo.Monto
ADD CONSTRAINT FK_ID_clientess
FOREIGN KEY (ID_clientes) REFERENCES dbo.Clientes(ID_clientes)

ALTER TABLE dbo.Region
ADD ID_clientes INT;

ALTER TABLE dbo.Region
ADD CONSTRAINT FK_ID_clientesss
FOREIGN KEY (ID_clientes) REFERENCES dbo.Clientes(ID_clientes)

UPDATE dbo.Clientes
SET ID_metodo = FLOOR(RAND(CHECKSUM(NEWID()))*38) + 1;

UPDATE dbo.Clientes
SET ID_monto = FLOOR(RAND(CHECKSUM(NEWID()))*38) + 1;

UPDATE dbo.Clientes
SET ID_region = FLOOR(RAND(CHECKSUM(NEWID()))*38) + 1;

UPDATE dbo.Metodo_Pago
SET ID_clientes = FLOOR(RAND(CHECKSUM(NEWID()))*38) + 1;

UPDATE dbo.Monto
SET ID_clientes = FLOOR(RAND(CHECKSUM(NEWID()))*38) + 1;

UPDATE dbo.Region
SET ID_clientes = FLOOR(RAND(CHECKSUM(NEWID()))*38) + 1;

UPDATE dbo.Clientes
SET Nombre = LEFT(Nombre, CHARINDEX(' ', Nombre) - 1)

UPDATE dbo.Clientes
SET Apellido = SUBSTRING(Apellido, CHARINDEX(' ', Apellido) + 1, LEN(Apellido))

'''¿Cuál es el ingreso total real de la empresa después de eliminar los valores erróneos?'''
SELECT SUM(Monto_Venta) AS Ingresos_Totales
FROM dbo.Monto
'''
Ingresos_Totales
65492,44
'''

'''¿De cuánto es el ticket promedio por venta?'''
SELECT AVG(Monto_Venta) AS Promedio_por_Venta
FROM dbo.Monto
GROUP BY Monto_Venta
ORDER BY Monto_Venta ASC

'''
Promedio_por_Venta
89,99
150
450
1250,5
3200
5000
'''

''' ¿Cuál es la región geográfica (Norte, Sur, Este, Oeste) que genera mayor volumen de ingresos?'''
SELECT rg.Region, SUM(mt.Monto_Venta) AS Volumen_Total 
FROM dbo.Clientes cl
JOIN dbo.Region rg ON cl.ID_clientes = rg.ID_clientes
JOIN dbo.Monto mt ON cl.ID_clientes = mt.ID_clientes
GROUP BY rg.Region
ORDER BY Volumen_Total DESC

'''
Region	Volumen_Total
Este	23790,99
Sur	    14789,99
Norte	13240,99
Oeste	11751
'''

'''¿Qué método de pago (Efectivo, Tarjeta_Credito, Transferencia) es el más utilizado por los clientes?'''
SELECT COUNT(*) AS Utilizadas
FROM dbo.Metodo_Pago
GROUP BY Metodo

'''
Utilizadas
21
12
5
'''

'''¿Quiénes son los clientes que aportan la mayor cantidad de transacciones o ingresos a la compañía?'''
SELECT Nombre, Apellido, SUM(mt.Monto_Venta) AS Ingreso_Total
FROM dbo.Clientes cl
JOIN dbo.Monto mt ON cl.ID_clientes = mt.ID_clientes
GROUP BY cl.Nombre, cl.Apellido
ORDER BY Ingreso_Total DESC

'''
Nombre	Apellido	Ingreso_Total
Sofia	martinez	25889,99
Ana	    maria rojas	21939,99
Carlos	gomez	    7450,5
Pedro	infante	    4069,97
Maria	elena sosa	3190,99
Lucas	perez	    2951
'''
