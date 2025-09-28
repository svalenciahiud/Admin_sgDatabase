USE proyectosinformaticos;

-- Inserta un nuevo docente encargado del proyecto
INSERT INTO docente (Documento, Nombre, Direccion, Titulo, AnosExperiencia) VALUES
('1010202030', 'Ricardo Montoya', 'Avenida de los Transportes 45', 'Magister en Logistica y Operaciones', 22);

-- Inserta un informático que participará en el proyecto
INSERT INTO informatico (Nombre, Tipo, Coste, Lenguajes) VALUES
('Sofia Alvarez', 'Fullstack', 75000.00, 'TypeScript, Go, Docker');

-- Inserta el nuevo proyecto, asociándolo al docente creado (suponiendo que su ID será 1)
INSERT INTO proyecto (Nombre, Aliado, Descripcion, Presupuesto, HorasEstimadas, FechaInicio, FechaFin, DocenteJefe) VALUES
('Plataforma de Optimizacion de Rutas', 'Logistica Global LTDA', 'Sistema inteligente para calcular las rutas de entrega más eficientes en tiempo real.', 450000.00, 2200, '2025-03-01', '2026-02-15', 1);

-- Registra un gasto inicial para el nuevo proyecto (suponiendo que su ID será 1)
INSERT INTO gasto (Descripcion, Fecha, Importe, TipoGasto, ProyectoCodigo) VALUES
('Licencias de software de mapeo (API)', '2025-03-20', 12000.00, 'Software', 1);

-- Define la primera fase del proyecto de logística
INSERT INTO fase (Nombre, FechaComienzo, FechaFin, Estado, ProyectoCodigo) VALUES
('Analisis y Requerimientos', '2025-03-01', '2025-04-15', 'Completada', 1);

-- Asigna un recurso a la primera fase del proyecto (suponiendo que el ID de la fase será 1)
INSERT INTO recurso (Nombre, Descripcion, Tipo, PeriodoUtilizado, FaseNumero) VALUES
('Analista de Negocios', 'Experto en logistica para definir requerimientos.', 'Humano', 'Marzo - Abril', 1);

-- Define un producto o entregable de la primera fase, asignado a un informático (suponiendo que el ID del informático es 1)
INSERT INTO producto (Nombre, Descripcion, Finalizado, FaseNumero, Responsable) VALUES
('Documento de Especificacion Funcional', 'Define el alcance y las funcionalidades del sistema de rutas.', 1, 1, 1);