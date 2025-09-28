-- MySQL dump 10.13  Distrib 8.0.33, for Linux (x86_64)
--
-- Host: localhost    Database: proyectosinformaticos
-- ------------------------------------------------------
-- Server version	8.0.33

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `docente`
--

DROP TABLE IF EXISTS `docente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `docente` (
  `Codigo` int NOT NULL AUTO_INCREMENT,
  `Documento` varchar(20) NOT NULL,
  `Nombre` varchar(100) NOT NULL,
  `Direccion` varchar(255) DEFAULT NULL,
  `Titulo` varchar(100) DEFAULT NULL,
  `AnosExperiencia` int DEFAULT NULL,
  PRIMARY KEY (`Codigo`),
  UNIQUE KEY `Documento` (`Documento`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `docente`
--

LOCK TABLES `docente` WRITE;
/*!40000 ALTER TABLE `docente` DISABLE KEYS */;
INSERT INTO `docente` VALUES (1,'123456789','Maria Lopez','Calle Falsa 123','PhD en Ingenieria de Software',15),(2,'987654321','Juan Perez','Avenida Siempreviva 742','Maestro en Gerencia de Proyectos',10),(3,'112233445','Ana Gomez','Carrera 5 #10-20','Licenciada en Informatica',8),(4,'556677889','Carlos Rodriguez','Calle 70 #5-15','Ingeniero de Sistemas',20),(5,'998877665','Laura Fernandez','Diagonal 45 #8-30','Especialista en Bases de Datos',12),(6,'223344556','David Martinez','Avenida 20 #12-50','PhD en Ciencias de la Computacion',18),(7,'334455667','Sofía Ramirez','Transversal 15 #30-45','Ingeniera de Telecomunicaciones',9),(8,'445566778','Pablo Sanchez','Calle 80 #25-10','Magister en Ciberseguridad',11),(9,'667788990','Valeria Torres','Avenida 1 #2-3','Ingeniera Industrial',7),(10,'778899001','Felipe Castro','Carrera 10 #20-30','Licenciado en Administracion',5),(11,'12345678','Profesor de Prueba',NULL,'Ingeniero de Sistemas',NULL);
/*!40000 ALTER TABLE `docente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fase`
--

DROP TABLE IF EXISTS `fase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fase` (
  `NumeroFase` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `FechaComienzo` date DEFAULT NULL,
  `FechaFin` date DEFAULT NULL,
  `Estado` enum('Planificada','En Progreso','Completada','Cancelada') NOT NULL,
  `ProyectoCodigo` int NOT NULL,
  PRIMARY KEY (`NumeroFase`),
  KEY `ProyectoCodigo` (`ProyectoCodigo`),
  CONSTRAINT `fase_ibfk_1` FOREIGN KEY (`ProyectoCodigo`) REFERENCES `proyecto` (`Codigo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fase`
--

LOCK TABLES `fase` WRITE;
/*!40000 ALTER TABLE `fase` DISABLE KEYS */;
INSERT INTO `fase` VALUES (1,'Planificacion','2025-01-10','2025-02-15','Completada',1),(2,'Diseno','2025-02-16','2025-04-30','Completada',1),(3,'Desarrollo','2025-05-01','2025-09-30','En Progreso',1),(4,'Pruebas','2025-10-01','2025-11-15','Planificada',1),(5,'Implementacion','2025-11-16','2025-12-20','Planificada',1),(6,'Analisis de Requisitos','2025-03-05','2025-03-31','Completada',2),(7,'Desarrollo Backend','2025-04-01','2025-08-31','En Progreso',2),(8,'Desarrollo Frontend','2025-05-15','2025-10-31','En Progreso',2),(9,'Despliegue','2025-11-01','2025-11-30','Planificada',2),(10,'Marketing','2025-03-15','2025-05-30','Completada',3);
/*!40000 ALTER TABLE `fase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gasto`
--

DROP TABLE IF EXISTS `gasto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gasto` (
  `Codigo` int NOT NULL AUTO_INCREMENT,
  `Descripcion` text,
  `Fecha` date NOT NULL,
  `Importe` decimal(10,2) NOT NULL,
  `TipoGasto` varchar(100) DEFAULT NULL,
  `ProyectoCodigo` int NOT NULL,
  PRIMARY KEY (`Codigo`),
  KEY `ProyectoCodigo` (`ProyectoCodigo`),
  CONSTRAINT `gasto_ibfk_1` FOREIGN KEY (`ProyectoCodigo`) REFERENCES `proyecto` (`Codigo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gasto`
--

LOCK TABLES `gasto` WRITE;
/*!40000 ALTER TABLE `gasto` DISABLE KEYS */;
INSERT INTO `gasto` VALUES (1,'Compra de servidores','2025-01-15',5000.00,'Hardware',1),(2,'Licencias de software','2025-03-10',2500.00,'Software',2),(3,'Publicidad en redes sociales','2025-02-20',1500.00,'Marketing',3),(4,'Pago de servicios de hosting','2025-04-25',800.00,'Servicios',4),(5,'Mantenimiento de bases de datos','2025-06-01',3000.00,'Servicios',5),(6,'Gastos de viaje equipo','2025-07-05',1200.00,'Viaticos',6),(7,'Adquisicion de equipo de desarrollo','2025-08-10',4500.00,'Hardware',7),(8,'Gastos de consultoria','2025-09-15',2000.00,'Servicios',8),(9,'Licencias de ilustracion','2025-10-25',700.00,'Software',9),(10,'Servicios de transporte de mercancia','2025-11-10',3500.00,'Logistica',10);
/*!40000 ALTER TABLE `gasto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `informatico`
--

DROP TABLE IF EXISTS `informatico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `informatico` (
  `Codigo` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Tipo` enum('Frontend','Backend','Fullstack','DevOps','Tester') NOT NULL,
  `Coste` decimal(10,2) NOT NULL,
  `Lenguajes` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `informatico`
--

LOCK TABLES `informatico` WRITE;
/*!40000 ALTER TABLE `informatico` DISABLE KEYS */;
INSERT INTO `informatico` VALUES (1,'Pedro Gomez','Backend',50000.00,'Python, Java'),(2,'Luisa Hernandez','Frontend',45000.00,'JavaScript, React'),(3,'Andres Vargas','Fullstack',60000.00,'Node.js, SQL, Vue.js'),(4,'Gabriela Diaz','DevOps',55000.00,'Docker, Kubernetes, AWS'),(5,'Ricardo Medina','Tester',40000.00,'Selenium, Jira'),(6,'Camila Ortiz','Backend',52000.00,'C#, .NET'),(7,'Miguel Romero','Frontend',48000.00,'Angular, TypeScript'),(8,'Daniela Morales','Fullstack',62000.00,'PHP, Laravel'),(9,'Esteban Ruiz','DevOps',58000.00,'Azure, Jenkins'),(10,'Paula Jimenez','Tester',42000.00,'Cypress, Jest');
/*!40000 ALTER TABLE `informatico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `Codigo` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Descripcion` text,
  `Finalizado` tinyint(1) DEFAULT '0',
  `FaseNumero` int NOT NULL,
  `Responsable` int DEFAULT NULL,
  PRIMARY KEY (`Codigo`),
  KEY `FaseNumero` (`FaseNumero`),
  KEY `Responsable` (`Responsable`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`FaseNumero`) REFERENCES `fase` (`NumeroFase`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`Responsable`) REFERENCES `informatico` (`Codigo`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Plan de Proyecto Detallado','Documento con cronograma y costos',1,1,3),(2,'Maqueta de UI/UX','Diseno de la interfaz de usuario',1,2,2),(3,'Modulo de Autenticacion','Codigo del sistema de inicio de sesion',0,3,1),(4,'Reporte de Pruebas de Carga','Documento con los resultados de las pruebas',0,4,5),(5,'Guia de Despliegue','Documentacion para la instalacion del sistema',0,5,4),(6,'Documento de Requisitos','Especificaciones detalladas del software',1,6,3),(7,'API del Servidor','Servicios de la API para la aplicacion',0,7,6),(8,'Aplicacion Frontend','Codigo de la interfaz de la aplicacion movil',0,8,7),(9,'Reporte de Seguridad','Analisis de vulnerabilidades de la aplicacion',0,9,10),(10,'Estrategia de Marketing','Plan para la promocion del e-commerce',1,10,8);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proyecto`
--

DROP TABLE IF EXISTS `proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyecto` (
  `Codigo` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Aliado` varchar(100) DEFAULT NULL,
  `Descripcion` text,
  `Presupuesto` decimal(10,2) DEFAULT NULL,
  `HorasEstimadas` int DEFAULT NULL,
  `FechaInicio` date DEFAULT NULL,
  `FechaFin` date DEFAULT NULL,
  `DocenteJefe` int DEFAULT NULL,
  PRIMARY KEY (`Codigo`),
  KEY `DocenteJefe` (`DocenteJefe`),
  CONSTRAINT `proyecto_ibfk_1` FOREIGN KEY (`DocenteJefe`) REFERENCES `docente` (`Codigo`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto`
--

LOCK TABLES `proyecto` WRITE;
/*!40000 ALTER TABLE `proyecto` DISABLE KEYS */;
INSERT INTO `proyecto` VALUES (1,'Sistema de Gestion Academica','Universidad XYZ','Desarrollo de un sistema para la gestion de notas y cursos.',250000.00,1500,'2025-01-10','2025-12-20',1),(2,'App Movil de Salud','Clínica ABC','Aplicación para el monitoreo de signos vitales en pacientes.',180000.00,1200,'2025-03-05','2025-11-30',2),(3,'Plataforma de E-commerce','Tienda Virtual S.A.','Creación de una plataforma de comercio electronico para una PYME.',300000.00,2000,'2025-02-01','2025-10-15',3),(4,'Software de Finanzas Personales','Banca Online','Herramienta para el seguimiento de gastos y presupuestos personales.',100000.00,800,'2025-04-20','2025-09-30',4),(5,'Sistema de Reservas Hoteleras','Hoteles Del Sol','Software para la gestion de reservas y check-in en hoteles.',220000.00,1600,'2025-05-15','2026-01-31',5),(6,'Portal de Noticias Interactivo','El Informador','Rediseño y desarrollo de un portal de noticias con funciones interactivas.',150000.00,1100,'2025-06-01','2025-12-15',6),(7,'Herramienta de Analisis de Datos','Empresa BigData','Software para el analisis y visualizacion de grandes conjuntos de datos.',400000.00,2500,'2025-07-10','2026-03-20',7),(8,'Aplicacion de Gestion de Proyectos','Agencia Consultora','Aplicacion web para la gestion interna de proyectos y tareas.',190000.00,1300,'2025-08-01','2026-02-28',8),(9,'Juego Educativo para Ninos','Editorial Educativa','Juego movil para ensenar matematicas de forma ludica.',90000.00,750,'2025-09-05','2026-04-10',9),(10,'Sistema de Logistica','Transportes Rapidos','Software para optimizar las rutas de entrega y la gestion de inventario.',280000.00,1800,'2025-10-20','2026-05-31',10),(11,'Proyecto a Actualizar',NULL,NULL,7500.00,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `proyecto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recurso`
--

DROP TABLE IF EXISTS `recurso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recurso` (
  `Codigo` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Descripcion` text,
  `Tipo` enum('Humano','Material','Software','Hardware') NOT NULL,
  `PeriodoUtilizado` varchar(100) DEFAULT NULL,
  `FaseNumero` int NOT NULL,
  PRIMARY KEY (`Codigo`),
  KEY `FaseNumero` (`FaseNumero`),
  CONSTRAINT `recurso_ibfk_1` FOREIGN KEY (`FaseNumero`) REFERENCES `fase` (`NumeroFase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recurso`
--

LOCK TABLES `recurso` WRITE;
/*!40000 ALTER TABLE `recurso` DISABLE KEYS */;
INSERT INTO `recurso` VALUES (1,'Equipo de Diseno','Personal de diseno UX/UI','Humano','Enero - Abril',1),(2,'Servidor de Desarrollo','Servidor para pruebas internas','Hardware','Febrero - Diciembre',2),(3,'Licencia de IDE','Licencia de entorno de desarrollo integrado','Software','Marzo - Noviembre',3),(4,'Tester QA','Personal para pruebas de calidad','Humano','Octubre - Noviembre',4),(5,'Servicios en la nube','Hosting y bases de datos en la nube','Software','Noviembre - Diciembre',5),(6,'Arquitecto de Soluciones','Experto en arquitectura de software','Humano','Marzo',6),(7,'Base de datos NoSQL','Base de datos para almacenar datos de salud','Software','Abril - Agosto',7),(8,'Biblioteca de Componentes UI','Libreria de componentes para la interfaz','Software','Mayo - Octubre',8),(9,'Servidor de produccion','Servidor para la aplicacion final','Hardware','Noviembre',9),(10,'Consultor de Marketing Digital','Experto en estrategias de marketing','Humano','Marzo - Mayo',10);
/*!40000 ALTER TABLE `recurso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schema_version`
--

DROP TABLE IF EXISTS `schema_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schema_version` (
  `id` int NOT NULL AUTO_INCREMENT,
  `version` int NOT NULL,
  `version_name` varchar(100) NOT NULL,
  `created_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schema_version`
--

LOCK TABLES `schema_version` WRITE;
/*!40000 ALTER TABLE `schema_version` DISABLE KEYS */;
INSERT INTO `schema_version` VALUES (1,1,'SGDB1.0__create_shema_database.sql','2025-09-26 01:18:34');
/*!40000 ALTER TABLE `schema_version` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 14:29:04
