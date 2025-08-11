-- Crear la base de datos
CREATE DATABASE Coppel_A1;
GO

USE Coppel_A1;
GO

-- Crear Tabla Centro de Trabajo
CREATE TABLE Centro_Trabajo (
    Numero_Centro INT PRIMARY KEY,
    Nombre_Centro NVARCHAR(100) NOT NULL,
    Ciudad NVARCHAR(100) NOT NULL
);

-- Crear Tabla Puesto
CREATE TABLE Puesto (
    Numero_Puesto INT PRIMARY KEY,
    Nombre_Puesto NVARCHAR(100) NOT NULL,
    Descripcion_Puesto NVARCHAR(200) NULL
);

-- Crear Tabla de Empleados
CREATE TABLE Empleado (
    Numero_Empleado INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL,
    Apellido_Paterno NVARCHAR(50) NOT NULL,
    Apellido_Materno NVARCHAR(50) NULL,
    Fecha_Nacimiento DATE NOT NULL,
    RFC AS (
    UPPER(
        LEFT(Apellido_Paterno,1) + 
        SUBSTRING(
            Apellido_Paterno, 
            PATINDEX('%[AEIOUaeiou]%', SUBSTRING(Apellido_Paterno, 2, LEN(Apellido_Paterno))) + 1, 1) +
        LEFT(Apellido_Materno,1) + 
        LEFT(Nombre,1)
    ) + 
    RIGHT(CONVERT(CHAR(8), Fecha_Nacimiento, 112), 6)
    ) PERSISTED,
    Numero_Centro INT NOT NULL,
    Numero_Puesto INT NOT NULL,
    Directivo BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Empleado_CentroTrabajo FOREIGN KEY (Numero_Centro)
        REFERENCES Centro_Trabajo (Numero_Centro),
    CONSTRAINT FK_Empleado_Puesto FOREIGN KEY (Numero_Puesto)
        REFERENCES Puesto (Numero_Puesto)
);

-- Crear Tabla de Directivos
CREATE TABLE Directivo (
    Numero_Empleado INT PRIMARY KEY,
    Numero_Centro_Supervisado INT NOT NULL,
    Prestacion_Combustible BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Directivo_Empleado FOREIGN KEY (Numero_Empleado)
        REFERENCES Empleado (Numero_Empleado)
        ON DELETE CASCADE,
    CONSTRAINT FK_Directivo_CentroTrabajo FOREIGN KEY (Numero_Centro_Supervisado)
        REFERENCES Centro_Trabajo (Numero_Centro)
);

-- Insertar datos de Centros de Trabajo
INSERT INTO Centro_Trabajo (Numero_Centro, Nombre_Centro, Ciudad)
VALUES
(101, 'Sucursal Centro', 'Culiacán'),
(102, 'Sucursal Norte', 'Mazatlán'),
(103, 'Sucursal Sur', 'Hermosillo'),
(104, 'Sucursal Plaza', 'Guadalajara'),
(105, 'Sucursal Este', 'Monterrey');

-- Insertar datos de Puestos
INSERT INTO Puesto (Numero_Puesto, Nombre_Puesto, Descripcion_Puesto)
VALUES
(1, 'Gerente de Sucursal', 'Responsable de la administración de la sucursal'),
(2, 'Asesor de Ventas', 'Atiende clientes y realiza ventas de productos'),
(3, 'Cajero', 'Encargado de cobros y operaciones de caja');

-- Insertar datos de Empleados
INSERT INTO Empleado (Nombre, Apellido_Paterno, Apellido_Materno, Fecha_Nacimiento, Numero_Centro, Numero_Puesto, Directivo)
VALUES
('Antonio', 'Guerrero', 'Hernandez', '2001-03-20', 101, 1, 1),
('Diana', 'Villeda', 'Perez', '1995-08-25', 102, 2, 0),
('Lucero', 'Ramirez', 'Sanchez', '2005-11-03', 103, 3, 0),
('Marcos', 'Lopez', 'Hernandez', '2000-02-14', 104, 2, 0),
('Carla Paola', 'Garcia', 'Diaz', '1990-07-09', 105, 1, 1);

-- Insertar datos de directivos Directivos
INSERT INTO Directivo (Numero_Empleado, Numero_Centro_Supervisado, Prestacion_Combustible)
VALUES
(1, 102, 1), -- Antonio supervisa la Sucursal Norte
(5, 103, 0); -- Carla supervisa la Sucursal Sur
