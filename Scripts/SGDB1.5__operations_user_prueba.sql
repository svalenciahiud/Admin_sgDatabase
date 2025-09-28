-- Añade un nuevo docente a la tabla docente
INSERT INTO docente (Documento, Nombre, Titulo)
VALUES ('12345678', 'Profesor de Prueba', 'Ingeniero de Sistemas');
-- Verifica que el docente se ha añadido correctamente
SELECT * FROM docente WHERE Documento = '12345678';

-- Consulta para obtener todos los informáticos de tipo 'Backend'
SELECT Nombre, Coste, Lenguajes FROM informatico WHERE Tipo = 'Backend';

-- Añade un proyecto para luego actualizarlo
INSERT INTO proyecto (Nombre, Presupuesto, DocenteJefe) VALUES ('Proyecto a Actualizar', 5000.00, NULL);
-- Actualiza el presupuesto del proyecto
UPDATE proyecto SET Presupuesto = 7500.00 WHERE Nombre = 'Proyecto a Actualizar';
-- Verifica que el presupuesto se ha actualizado correctamente
SELECT * FROM proyecto WHERE Nombre = 'Proyecto a Actualizar';

-- Eliminar proyecto específico
DELETE FROM proyecto WHERE Nombre = 'Proyecto Cascada';