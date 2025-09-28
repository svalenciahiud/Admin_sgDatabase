-- Creación del schema que almacenara las tablas e información de los proyectos informáticos
CREATE SCHEMA IF NOT EXISTS proyectosinformaticos;

USE proyectosinformaticos;

CREATE TABLE
    IF NOT EXISTS schema_version (
        id INT NOT NULL AUTO_INCREMENT,
        version INT NOT NULL,
        version_name VARCHAR(100) NOT NULL,
        created_date DATETIME NOT NULL,
        PRIMARY KEY (id)
);

INSERT INTO
    schema_version (version, version_name, created_date) VALUES(1,'SGDB1.0__create_shema_database.sql', NOW());

-- ROLLBACK (Para eliminar la migración en caso de fallos de manera ordenada)
-- DROP TABLE IF EXISTS schema_version;
-- DROP SCHEMA proyectosinformaticos;