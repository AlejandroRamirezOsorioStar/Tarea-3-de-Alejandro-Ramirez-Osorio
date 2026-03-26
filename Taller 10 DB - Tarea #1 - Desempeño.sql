-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS GreenPower;

-- Seleccionarla para usarla
USE GreenPower;

-- 1. Creación de las tablas.

DROP TABLE Planta

SHOW TABLES;

DESCRIBE ???

-- Tabla principal de plantas de energía

CREATE TABLE Planta (
    codigo_planta INT,
    nombre VARCHAR(255),
    tipo VARCHAR(255),
    ubicacion VARCHAR(255),
    capacidad_instalada_MW DECIMAL(10,2),
    estado_operativo VARCHAR(255)
);

SELECT * FROM Planta

DESCRIBE Planta;

-- Tabla de equipos
CREATE TABLE Equipo (
    numero_serie INT,
    tipo VARCHAR(255),
    marca VARCHAR(255),
    modelo VARCHAR(255),
    codigo_planta INT
);

SELECT * FROM Equipo

DESCRIBE Equipo;

-- Tabla de estaciones meteorológicas
CREATE TABLE Estacion (
    codigo_estacion INT,
    ubicacion VARCHAR(255)
);

SELECT * FROM Estacion

DESCRIBE Estacion;

-- Tabla de lecturas meteorológicas
CREATE TABLE Lectura (
    id_lectura INT NOT NULL,
    codigo_estacion INT,
    fecha DATETIME,
    tipo VARCHAR(50),
    valor DECIMAL(10,2)
);

SELECT * FROM Lectura

DESCRIBE Lectura;

SHOW TABLES;

-- Tabla de producción energética
CREATE TABLE Produccion (
    id_produccion INT NOT NULL,
    codigo_planta INT,
    fecha DATE,
    energia_generada DECIMAL(10,2)
);

SELECT * FROM Produccion

DESCRIBE Produccion;

-- Tabla de incidencias
CREATE TABLE Incidencia (
    codigo_incidencia INT,
    codigo_planta INT,
    descripcion TEXT
);

SELECT * FROM Incidencia

DESCRIBE Incidencia;

-- 2. Aquí van a ir las Primeary Keys por que bueno, no se, me gusta tenerlo todo ordenado.

-- Clave primaria de Planta
ALTER TABLE Planta
ADD CONSTRAINT pk_planta PRIMARY KEY (codigo_planta);

-- Clave primaria de Equipo
ALTER TABLE Equipo
ADD CONSTRAINT pk_equipo PRIMARY KEY (numero_serie);

-- Clave primaria de Estacion
ALTER TABLE Estacion
ADD CONSTRAINT pk_estacion PRIMARY KEY (codigo_estacion);

-- Clave primaria de Lectura
ALTER TABLE Lectura
MODIFY COLUMN id_lectura INT NOT NULL AUTO_INCREMENT,
ADD CONSTRAINT pk_lectura PRIMARY KEY (id_lectura);

-- Clave primaria de Produccion
ALTER TABLE Produccion
MODIFY COLUMN id_produccion INT NOT NULL AUTO_INCREMENT,
ADD CONSTRAINT pk_produccion PRIMARY KEY (id_produccion);

-- Clave primaria de Incidencia
ALTER TABLE Incidencia
ADD CONSTRAINT pk_incidencia PRIMARY KEY (codigo_incidencia);

-- 3. Creación de las foreign Keys.

-- Relación: Equipo pertenece a una Planta
ALTER TABLE Equipo
ADD CONSTRAINT fk_equipo_planta
FOREIGN KEY (codigo_planta)
REFERENCES Planta(codigo_planta)
ON DELETE CASCADE;

-- Relación: Lectura pertenece a una Estación
ALTER TABLE Lectura
ADD CONSTRAINT fk_lectura_estacion
FOREIGN KEY (codigo_estacion)
REFERENCES Estacion(codigo_estacion)
ON DELETE CASCADE;

-- Relación: Producción pertenece a una Planta
ALTER TABLE Produccion
ADD CONSTRAINT fk_produccion_planta
FOREIGN KEY (codigo_planta)
REFERENCES Planta(codigo_planta)
ON DELETE CASCADE;

-- Relación: Incidencia pertenece a una Planta
ALTER TABLE Incidencia
ADD CONSTRAINT fk_incidencia_planta
FOREIGN KEY (codigo_planta)
REFERENCES Planta(codigo_planta)
ON DELETE CASCADE;

-- 4. Creación de las index.

-- Índice para búsquedas por fecha en producción
CREATE INDEX idx_fecha_produccion 
ON Produccion(fecha);

-- Índice compuesto para búsquedas por planta y fecha
CREATE INDEX idx_planta_fecha 
ON Produccion(codigo_planta, fecha);

-- Índice único para evitar duplicados en equipos
CREATE UNIQUE INDEX idx_numero_serie 
ON Equipo(numero_serie);

-- Índice FULLTEXT para buscar en descripciones
ALTER TABLE Incidencia 
ADD FULLTEXT(descripcion);

-- 5. Consultas de ejemplo.

-- Consulta básica con WHERE
-- Muestra plantas con capacidad mayor a 50 MW
SELECT * FROM Planta
WHERE capacidad_instalada_MW > 50;

-- Consulta con AND
-- Equipos activos con buena eficiencia (ejemplo)
SELECT * FROM Equipo
WHERE marca = 'Siemens' AND modelo = 'X100';

-- Consulta con BETWEEN
-- Producción en un rango de fechas
SELECT * FROM Produccion
WHERE fecha BETWEEN '2025-01-01' AND '2025-12-31';

-- Consulta con IN
SELECT * FROM Planta
WHERE tipo IN ('solar', 'eolica');

-- Consulta con LIKE
SELECT * FROM Incidencia
WHERE descripcion LIKE '%fallo%';

-- 6. Consultas de no se que así avanzadas.

-- Suma de energía generada por planta
SELECT codigo_planta, SUM(energia_generada) AS total_energia
FROM Produccion
GROUP BY codigo_planta;

-- Ordenar resultados
SELECT * FROM Produccion
ORDER BY fecha DESC;

-- Limitar resultados
SELECT * FROM Produccion
LIMIT 5;

-- NULL
SELECT * FROM Incidencia
WHERE descripcion IS NULL;

-- Agrupación por año
SELECT YEAR(fecha) AS año, SUM(energia_generada)
FROM Produccion
GROUP BY YEAR(fecha);

-- Insert de ejemplo para plantas de energía
INSERT INTO Planta (codigo_planta, nombre, tipo, ubicacion, capacidad_instalada_MW, estado_operativo)
VALUES
(1, 'Solar Alpha', 'solar', 'Desierto de Atacama', 75.5, 'Operativa'),
(2, 'Eólica Beta', 'eolica', 'Costa Atlántica', 120.0, 'Operativa'),
(3, 'Hidro Gamma', 'hidroeléctrica', 'Río Amazonas', 200.0, 'En Mantenimiento');

-- Insert de ejemplo para equipos
INSERT INTO Equipo (numero_serie, tipo, marca, modelo, codigo_planta)
VALUES
(1001, 'Panel Solar', 'SunPower', 'SPX-300', 1),
(1002, 'Panel Solar', 'LG', 'LG-400', 1),
(2001, 'Aerogenerador', 'Siemens', 'SG-5.0', 2),
(2002, 'Aerogenerador', 'GE', 'GE-3.6', 2),
(3001, 'Turbina Hidráulica', 'Andritz', 'AT-250', 3);

-- Insert de ejemplo para estaciones meteorológicas
INSERT INTO Estacion (codigo_estacion, ubicacion)
VALUES
(1, 'Desierto de Atacama'),
(2, 'Costa Atlántica'),
(3, 'Río Amazonas');

-- Insert de ejemplo para lecturas meteorológicas
INSERT INTO Lectura (codigo_estacion, fecha, tipo, valor)
VALUES
(1, '2026-03-25 08:00:00', 'radiacion solar', 950.5),
(1, '2026-03-25 08:00:00', 'temperatura', 35.2),
(2, '2026-03-25 09:00:00', 'velocidad viento', 12.3),
(2, '2026-03-25 09:00:00', 'temperatura', 28.7),
(3, '2026-03-25 10:00:00', 'precipitacion', 15.0);

-- Insert de ejemplo para producción energética
INSERT INTO Produccion (codigo_planta, fecha, energia_generada)
VALUES
(1, '2026-03-25', 1800.5),
(1, '2026-03-26', 1750.2),
(2, '2026-03-25', 4200.0),
(3, '2026-03-25', 5500.0);

-- Insert de ejemplo para incidencias
INSERT INTO Incidencia (codigo_incidencia, codigo_planta, descripcion)
VALUES
(1, 1, 'Fallo menor en inversor solar, reparado el mismo día'),
(2, 2, 'Aerogenerador detenido por mantenimiento programado'),
(3, 3, 'Nivel de agua bajo, producción afectada');