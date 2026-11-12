CREATE DATABASE  IF NOT EXISTS `grupo03_sistema_almacen` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `grupo03_sistema_almacen`;
-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: grupo03_sistema_almacen
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `almacen`
--

DROP TABLE IF EXISTS `almacen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `almacen` (
  `idAlmacen` int NOT NULL AUTO_INCREMENT,
  `idUbicacionAlmacen` int NOT NULL,
  `idTipoAlmacen` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ubicacion` text,
  `capacidadM3` decimal(10,2) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idAlmacen`),
  KEY `idUbicacionAlmacen` (`idUbicacionAlmacen`),
  KEY `idTipoAlmacen` (`idTipoAlmacen`),
  CONSTRAINT `almacen_ibfk_1` FOREIGN KEY (`idUbicacionAlmacen`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `almacen_ibfk_2` FOREIGN KEY (`idTipoAlmacen`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `almacen`
--

LOCK TABLES `almacen` WRITE;
/*!40000 ALTER TABLE `almacen` DISABLE KEYS */;
INSERT INTO `almacen` VALUES (1,10,13,'Almacén Central - Lima','Av. Central 123 - Ate',1500.00,'1'),(2,11,14,'Almacén Norte - Callao','Av. Gambetta 456',2000.00,'1'),(3,12,14,'Almacén Sur - Lurin','Km 25 Panamericana Sur',3000.00,'1'),(4,10,15,'Almacén Repuestos','Calle Los Talleres 89',500.00,'1'),(5,10,14,'Almacén Secundario','Av. Argentina 999',800.00,'1');
/*!40000 ALTER TABLE `almacen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo`
--

DROP TABLE IF EXISTS `catalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo` (
  `idCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo`
--

LOCK TABLES `catalogo` WRITE;
/*!40000 ALTER TABLE `catalogo` DISABLE KEYS */;
INSERT INTO `catalogo` VALUES (1,'Categoría Producto','1'),(2,'Tipo Movimiento','1'),(3,'Unidad Medida','1'),(4,'Estado Orden','1'),(5,'Ubicación Almacén','1'),(6,'Tipo Almacén','1'),(7,'Tipo Proveedor','1'),(8,'Condición de Pago','1');
/*!40000 ALTER TABLE `catalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `datacatalogo`
--

DROP TABLE IF EXISTS `datacatalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `datacatalogo` (
  `idDataCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT '1',
  `idCatalogo` int NOT NULL,
  PRIMARY KEY (`idDataCatalogo`),
  KEY `idCatalogo` (`idCatalogo`),
  CONSTRAINT `datacatalogo_ibfk_1` FOREIGN KEY (`idCatalogo`) REFERENCES `catalogo` (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `datacatalogo`
--

LOCK TABLES `datacatalogo` WRITE;
/*!40000 ALTER TABLE `datacatalogo` DISABLE KEYS */;
INSERT INTO `datacatalogo` VALUES (1,'Electrónica','1',1),(2,'Oficina','1',1),(3,'Entrada por Compra','1',2),(4,'Salida por Venta','1',2),(5,'Transferencia','1',2),(6,'Unidad','1',3),(7,'Caja','1',3),(8,'Completado','1',4),(9,'Pendiente','1',4),(10,'Lima','1',5),(11,'Callao','1',5),(12,'Lurín','1',5),(13,'Central','1',6),(14,'Regional','1',6),(15,'Repuestos','1',6),(16,'Distribuidor','1',7),(17,'Importador','1',7),(18,'Fabricante','1',7),(19,'Contado','1',8),(20,'Crédito 30 días','1',8);
/*!40000 ALTER TABLE `datacatalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_movimiento`
--

DROP TABLE IF EXISTS `detalle_movimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_movimiento` (
  `idDetalle` int NOT NULL AUTO_INCREMENT,
  `idMovimiento` int NOT NULL,
  `idProducto` int NOT NULL,
  `cantidad` int NOT NULL,
  `costoUnitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idDetalle`),
  KEY `idMovimiento` (`idMovimiento`),
  KEY `idProducto` (`idProducto`),
  CONSTRAINT `detalle_movimiento_ibfk_1` FOREIGN KEY (`idMovimiento`) REFERENCES `movimiento_inventario` (`idMovimiento`),
  CONSTRAINT `detalle_movimiento_ibfk_2` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_movimiento`
--

LOCK TABLES `detalle_movimiento` WRITE;
/*!40000 ALTER TABLE `detalle_movimiento` DISABLE KEYS */;
INSERT INTO `detalle_movimiento` VALUES (1,1,1,10,3200.00),(2,1,2,20,850.00),(3,2,3,50,100.00),(4,3,1,2,3500.00),(5,4,4,15,150.00);
/*!40000 ALTER TABLE `detalle_movimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimiento_inventario`
--

DROP TABLE IF EXISTS `movimiento_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimiento_inventario` (
  `idMovimiento` int NOT NULL AUTO_INCREMENT,
  `idTipoMovimiento` int NOT NULL,
  `idAlmacen` int NOT NULL,
  `idUsuario` int NOT NULL,
  `fechaMovimiento` datetime DEFAULT CURRENT_TIMESTAMP,
  `observacion` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idMovimiento`),
  KEY `idTipoMovimiento` (`idTipoMovimiento`),
  KEY `idAlmacen` (`idAlmacen`),
  KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `movimiento_inventario_ibfk_1` FOREIGN KEY (`idTipoMovimiento`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `movimiento_inventario_ibfk_2` FOREIGN KEY (`idAlmacen`) REFERENCES `almacen` (`idAlmacen`),
  CONSTRAINT `movimiento_inventario_ibfk_3` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimiento_inventario`
--

LOCK TABLES `movimiento_inventario` WRITE;
/*!40000 ALTER TABLE `movimiento_inventario` DISABLE KEYS */;
INSERT INTO `movimiento_inventario` VALUES (1,3,1,2,'2026-03-10 09:00:00','Ingreso de stock inicial proveedores','1'),(2,3,1,2,'2026-03-11 10:30:00','Ingreso lote de Laptops','1'),(3,4,1,3,'2026-03-12 14:00:00','Despacho a cliente corporativo','1'),(4,5,1,2,'2026-03-13 16:20:00','Transferencia hacia Almacén Callao','1'),(5,4,2,3,'2026-03-14 11:10:00','Venta directa en tienda Callao','1');
/*!40000 ALTER TABLE `movimiento_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opcion`
--

DROP TABLE IF EXISTS `opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opcion` (
  `idOpcion` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  `ruta` text,
  `tipo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idOpcion`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opcion`
--

LOCK TABLES `opcion` WRITE;
/*!40000 ALTER TABLE `opcion` DISABLE KEYS */;
INSERT INTO `opcion` VALUES (1,'Gestión Usuarios','1','crudUsuario','1'),(2,'Productos','1','crudProducto','1'),(3,'Entradas','1','ingresoStock','1'),(4,'Salidas','1','salidaStock','1'),(5,'Kardex','1','kardex','1');
/*!40000 ALTER TABLE `opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_compra`
--

DROP TABLE IF EXISTS `orden_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_compra` (
  `idOrdenCompra` int NOT NULL AUTO_INCREMENT,
  `idAlmacen` int NOT NULL,
  `idProveedor` int NOT NULL,
  `idEstadoOrden` int NOT NULL,
  `fechaOrden` datetime DEFAULT CURRENT_TIMESTAMP,
  `montoTotal` decimal(10,2) DEFAULT '0.00',
  `observacion` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idOrdenCompra`),
  KEY `idAlmacen` (`idAlmacen`),
  KEY `idProveedor` (`idProveedor`),
  KEY `idEstadoOrden` (`idEstadoOrden`),
  CONSTRAINT `orden_compra_ibfk_1` FOREIGN KEY (`idAlmacen`) REFERENCES `almacen` (`idAlmacen`),
  CONSTRAINT `orden_compra_ibfk_2` FOREIGN KEY (`idProveedor`) REFERENCES `proveedor` (`idProveedor`),
  CONSTRAINT `orden_compra_ibfk_3` FOREIGN KEY (`idEstadoOrden`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_compra`
--

LOCK TABLES `orden_compra` WRITE;
/*!40000 ALTER TABLE `orden_compra` DISABLE KEYS */;
INSERT INTO `orden_compra` VALUES (1,1,1,8,'2026-03-05 09:00:00',32000.00,'Compra de laptops para stock inicial','1'),(2,1,2,8,'2026-03-06 10:30:00',17000.00,'Compra de monitores','1'),(3,2,3,9,'2026-03-08 11:00:00',6000.00,'Reposición de papel bond','1'),(4,1,4,8,'2026-03-09 15:00:00',9000.00,'Compra de teclados mecánicos','1'),(5,3,5,9,'2026-03-10 16:45:00',6750.00,'Compra de sillas ergonómicas','1');
/*!40000 ALTER TABLE `orden_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `idProducto` int NOT NULL AUTO_INCREMENT,
  `idCategoria` int NOT NULL,
  `idUnidadMedida` int NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precioUnitario` decimal(10,2) DEFAULT '0.00',
  `stockActual` int DEFAULT '0',
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idProducto`),
  KEY `idCategoria` (`idCategoria`),
  KEY `idUnidadMedida` (`idUnidadMedida`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`idCategoria`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`idUnidadMedida`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,1,6,'PROD-001','Laptop Core i7',3500.00,25,'1'),(2,1,6,'PROD-002','Monitor 27 Pulgadas',950.00,40,'1'),(3,2,7,'PROD-003','Papel Bond A4 (Caja)',120.00,100,'1'),(4,1,6,'PROD-004','Teclado Mecánico',180.00,60,'1'),(5,2,6,'PROD-005','Silla Ergonómica',450.00,15,'1');
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `idProveedor` int NOT NULL AUTO_INCREMENT,
  `idTipoProveedor` int NOT NULL,
  `idCondicionPago` int NOT NULL,
  `ruc` varchar(11) NOT NULL,
  `razonSocial` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idProveedor`),
  KEY `idTipoProveedor` (`idTipoProveedor`),
  KEY `idCondicionPago` (`idCondicionPago`),
  CONSTRAINT `proveedor_ibfk_1` FOREIGN KEY (`idTipoProveedor`) REFERENCES `datacatalogo` (`idDataCatalogo`),
  CONSTRAINT `proveedor_ibfk_2` FOREIGN KEY (`idCondicionPago`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES (1,16,20,'20100011111','Tech Supplies SAC','014589632','1'),(2,16,19,'20200022222','Logística Global EIRL','017896541','1'),(3,16,20,'20300033333','Distribuidora Peruana SA','012365478','1'),(4,16,19,'20400044444','Laptops y Mas SRL','019874563','1'),(5,17,19,'20500055555','Importaciones Express','013216549','1');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `idRol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idRol`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'Administrador','1'),(2,'Almacenero','1'),(3,'Comprador','1'),(4,'Auditor','1'),(5,'Supervisor','1');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_has_opcion`
--

DROP TABLE IF EXISTS `rol_has_opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_has_opcion` (
  `idrol` int NOT NULL,
  `idopcion` int NOT NULL,
  PRIMARY KEY (`idrol`,`idopcion`),
  KEY `idopcion` (`idopcion`),
  CONSTRAINT `rol_has_opcion_ibfk_1` FOREIGN KEY (`idrol`) REFERENCES `rol` (`idRol`),
  CONSTRAINT `rol_has_opcion_ibfk_2` FOREIGN KEY (`idopcion`) REFERENCES `opcion` (`idOpcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_has_opcion`
--

LOCK TABLES `rol_has_opcion` WRITE;
/*!40000 ALTER TABLE `rol_has_opcion` DISABLE KEYS */;
INSERT INTO `rol_has_opcion` VALUES (1,1),(1,2),(2,3),(2,4),(4,5);
/*!40000 ALTER TABLE `rol_has_opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_almacen`
--

DROP TABLE IF EXISTS `stock_almacen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_almacen` (
  `idStock` int NOT NULL AUTO_INCREMENT,
  `idAlmacen` int NOT NULL,
  `idProducto` int NOT NULL,
  `cantidad` int NOT NULL DEFAULT '0',
  `stockMinimo` int DEFAULT '0',
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idStock`),
  UNIQUE KEY `almacen_producto_UNIQUE` (`idAlmacen`,`idProducto`),
  KEY `idAlmacen` (`idAlmacen`),
  KEY `idProducto` (`idProducto`),
  CONSTRAINT `stock_almacen_ibfk_1` FOREIGN KEY (`idAlmacen`) REFERENCES `almacen` (`idAlmacen`),
  CONSTRAINT `stock_almacen_ibfk_2` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_almacen`
--

LOCK TABLES `stock_almacen` WRITE;
/*!40000 ALTER TABLE `stock_almacen` DISABLE KEYS */;
INSERT INTO `stock_almacen` VALUES (1,1,1,15,5,'1'),(2,2,1,10,3,'1'),(3,1,2,25,10,'1'),(4,3,2,15,5,'1'),(5,2,3,60,20,'1'),(6,3,3,40,20,'1'),(7,1,4,60,10,'1'),(8,5,5,15,5,'1');
/*!40000 ALTER TABLE `stock_almacen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `dni` varchar(8) DEFAULT NULL,
  `login` varchar(15) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `fechaRegistro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Jefe','Almacen','11111111','admin','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','jefe@almacen.com','2026-01-01 08:00:00'),(2,'Operario','Uno','22222222','op1','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','op1@almacen.com','2026-01-02 08:00:00'),(3,'Operario','Dos','33333333','op2','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','op2@almacen.com','2026-01-03 08:00:00'),(4,'Proveedor','Contacto','44444444','prov1','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','prov1@almacen.com','2026-01-04 08:00:00'),(5,'Auditor','Inventario','55555555','audit','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','audit@almacen.com','2026-01-05 08:00:00');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_has_rol`
--

DROP TABLE IF EXISTS `usuario_has_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_has_rol` (
  `idUsuario` int NOT NULL,
  `idRol` int NOT NULL,
  PRIMARY KEY (`idUsuario`,`idRol`),
  KEY `idRol` (`idRol`),
  CONSTRAINT `usuario_has_rol_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `usuario_has_rol_ibfk_2` FOREIGN KEY (`idRol`) REFERENCES `rol` (`idRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_has_rol`
--

LOCK TABLES `usuario_has_rol` WRITE;
/*!40000 ALTER TABLE `usuario_has_rol` DISABLE KEYS */;
INSERT INTO `usuario_has_rol` VALUES (1,1),(2,2),(3,2),(4,3),(5,4);
/*!40000 ALTER TABLE `usuario_has_rol` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-12 16:10:01
