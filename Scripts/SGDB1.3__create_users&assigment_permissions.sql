-- Crear usuario_evidencia
CREATE USER 'usuario_evidencia'@'%' IDENTIFIED BY '#Medellin2025';

-- Asignar permisos de solo visualización a usuario_evidencia
GRANT SELECT ON proyectosinformaticos.* TO 'usuario_evidencia'@'%';

-- Verificar si usuario_evidencia existe en la base de datos
SELECT user, host FROM mysql.user WHERE user = 'usuario_evidencia' AND host = '%';

-- Verificar permisos aplicados a usuario_evidencia
SHOW GRANTS FOR 'usuario_evidencia'@'%';

-- Crear usuario_prueba
CREATE USER 'usuario_prueba'@'%' IDENTIFIED BY '#Bogota2025';

-- Asignar permisos visualización, creación y modificación a usuario_prueba
GRANT SELECT, INSERT, UPDATE ON proyectosinformaticos.* TO 'usuario_prueba'@'%';

-- Verificar si usuario_prueba existe en la base de datos
SELECT user, host FROM mysql.user WHERE user = 'usuario_prueba' AND host = '%';

-- Verificar permisos aplicados a usuario_prueba
SHOW GRANTS FOR 'usuario_prueba'@'%';