CREATE DATABASE  IF NOT EXISTS `godriver` 

DROP TABLE IF EXISTS `admins`;

CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` char(64) NOT NULL,
  `email` char(128) NOT NULL,
  `senha` char(128) NOT NULL,
  `tel` char(16) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `admins` WRITE;

INSERT INTO `admins` VALUES (1,'Admin1','Admin1@gmail.com','123','98124-9852'),(2,'Admin2','Admin2@gmail.com','123','(99932-3240'),(3,'Admin3','Admin3@gmail.com','123','98275-9753'),(4,'Admin4','Admin14@gmail.com','123','99697-1487');

UNLOCK TABLES;

DROP TABLE IF EXISTS `carros`;

CREATE TABLE `carros` (
  `id_carros` int NOT NULL AUTO_INCREMENT,
  `img` char(30) DEFAULT NULL,
  `marca` char(30) DEFAULT NULL,
  `nome` char(30) DEFAULT NULL,
  `valor` decimal(30,0) DEFAULT NULL,
  PRIMARY KEY (`id_carros`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `carros` WRITE;

INSERT INTO `carros` VALUES (1,'Audi_Q3.png','Audi','Q3',6000),(2,'Mobi.png','Fiat','Mobi',1000),(3,'argo.png','Fiat','Argo',1500),(4,'Fiat strada.png','Fiat','Strada',2200),(5,'hb20.png','Hyundai','Hb20',1800),(6,'Fiat_Cronos.png','Fiat','Cronos',2900),(7,'Chevrolet.png','Chevrolet','Tracker',4500),(8,'Citroern.png','Citroen','C3',3000),(9,'jeep.png','Jeep','Renegade',2900),(10,'Fiorino.png','Fiat','Fiorino',1990),(11,'Toyota.png','Toyota','Corolla',1890);

UNLOCK TABLES;

DROP TABLE IF EXISTS `cliente`;

CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` char(64) NOT NULL,
  `email` char(128) NOT NULL,
  `senha` char(128) NOT NULL,
  `tel` char(16) NOT NULL,
  `CPF` char(16) NOT NULL,
  `sexo` char(16) NOT NULL,
  `data_cad` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `CPF` (`CPF`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `cliente` WRITE;

UNLOCK TABLES;


DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedidos` int NOT NULL AUTO_INCREMENT,
  `id_produto` int NOT NULL,
  `quantidade` int DEFAULT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `data_pedido` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_pedidos`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


LOCK TABLES `pedidos` WRITE;

UNLOCK TABLES;

DROP TABLE IF EXISTS `produtos`;

CREATE TABLE `produtos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `marca` char(20) DEFAULT NULL,
  `nome` char(200) DEFAULT NULL,
  `quantidade` int DEFAULT NULL,
  `preco` double DEFAULT NULL,
  `foto` char(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `produtos` WRITE;

INSERT INTO `produtos` VALUES (1,'Fiat','Mobi',10,1000,'tcc/Mobi.png'),(2,'Fiat','Argo',6,1500,'tcc/argo.png'),(3,'Fiat','Strada',5,2200,'tcc/Fiat strada.png'),(4,'Hyundai','Hb20',2,1800,'tcc/hb20.png'),(5,'Fiat','Cronos',1,2900,'tcc/Fiat_Cronos.png'),(6,'Chevrolet','Tracker',6,4500,'tcc/Chevrolet.png'),(7,'Citroen','C3',9,3000,'tcc/Citroern.png'),(8,'Audi','Q3',10,6000,'tcc/Audi__Q3.png');

UNLOCK TABLES;


DROP TABLE IF EXISTS `veiculos`;

CREATE TABLE `veiculos` (
  `id_veic` int NOT NULL AUTO_INCREMENT,
  `marca` char(16) NOT NULL,
  `modelo` char(32) NOT NULL,
  `cor` char(16) NOT NULL,
  `chassi` char(20) NOT NULL,
  `placa` char(16) NOT NULL,
  `portas` int NOT NULL,
  `ano_fabri` int NOT NULL,
  `cambio` char(6) NOT NULL,
  `tracao` char(4) NOT NULL,
  PRIMARY KEY (`id_veic`),
  UNIQUE KEY `chassi` (`chassi`),
  UNIQUE KEY `placa` (`placa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

LOCK TABLES `veiculos` WRITE;

UNLOCK TABLES;

