-- Consultar todos los proyectos
SELECT * FROM proyecto;

-- Unir tablas para obtener información
SELECT p.Nombre AS Proyecto, d.Nombre AS JefeDeProyecto
FROM proyecto p
JOIN docente d ON p.DocenteJefe = d.Codigo;

-- Esto fallará
INSERT INTO docente (Documento, Nombre) VALUES ('9999', 'Usuario de Solo Lectura');

-- Esto fallará
UPDATE proyecto SET Presupuesto = 1000 WHERE Codigo = 1;

-- Esto fallará
DELETE FROM docente WHERE Codigo = 1;