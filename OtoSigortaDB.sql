CREATE DATABASE  IF NOT EXISTS `otosigortadb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `otosigortadb`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: otosigortadb
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `araclar`
--

DROP TABLE IF EXISTS `araclar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `araclar` (
  `AracID` int NOT NULL AUTO_INCREMENT,
  `MusteriID` int NOT NULL,
  `Plaka` varchar(20) NOT NULL,
  `Marka` varchar(50) NOT NULL,
  `Model` varchar(50) NOT NULL,
  `ModelYili` int NOT NULL,
  `AracDegeri` decimal(10,2) NOT NULL,
  PRIMARY KEY (`AracID`),
  UNIQUE KEY `Plaka` (`Plaka`),
  KEY `MusteriID` (`MusteriID`),
  CONSTRAINT `araclar_ibfk_1` FOREIGN KEY (`MusteriID`) REFERENCES `musteriler` (`MusteriID`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `araclar`
--

LOCK TABLES `araclar` WRITE;
/*!40000 ALTER TABLE `araclar` DISABLE KEYS */;
INSERT INTO `araclar` VALUES (1,1,'34ABC101','Volkswagen','Passat',2022,1450000.00),(2,2,'06ANK202','Toyota','Corolla',2023,1250000.00),(3,3,'35IZM303','Renault','Megane',2021,980000.00),(4,4,'16BRS404','Fiat','Egea',2024,920000.00),(5,5,'34DEF105','BMW','320i',2023,2250000.00),(6,6,'06GHJ206','Honda','Civic',2022,1320000.00),(7,7,'35KLM307','Hyundai','Tucson',2023,1680000.00),(8,8,'16NPR408','Ford','Focus',2021,1050000.00),(9,9,'34STU109','Mercedes','C200',2024,2850000.00),(10,10,'06VYZ210','Peugeot','3008',2022,1540000.00),(11,11,'35BCN311','Opel','Astra',2020,890000.00),(12,12,'16DMR412','Skoda','Octavia',2023,1480000.00),(13,13,'34FGH113','Audi','A4',2022,2150000.00),(14,14,'06JKL214','Nissan','Qashqai',2021,1390000.00),(15,15,'35MNP315','Kia','Sportage',2024,1790000.00),(16,16,'34CEM24','BMW','M4',2026,17000000.00),(17,17,'34UVY117','Togg','T10X',2024,1850000.00),(18,18,'06ZAB218','Volvo','XC40',2023,2300000.00),(19,19,'35CDE319','Seat','Leon',2021,1020000.00),(20,20,'16EFG420','Citroen','C4',2023,1180000.00),(21,21,'34HJK121','Volkswagen','Golf',2020,1120000.00);
/*!40000 ALTER TABLE `araclar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calisanlar`
--

DROP TABLE IF EXISTS `calisanlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calisanlar` (
  `CalisanID` int NOT NULL AUTO_INCREMENT,
  `Ad` varchar(50) NOT NULL,
  `Soyad` varchar(50) NOT NULL,
  `Gorevi` varchar(50) NOT NULL,
  `Telefon` varchar(15) NOT NULL,
  `Maas` decimal(10,2) NOT NULL,
  PRIMARY KEY (`CalisanID`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calisanlar`
--

LOCK TABLES `calisanlar` WRITE;
/*!40000 ALTER TABLE `calisanlar` DISABLE KEYS */;
INSERT INTO `calisanlar` VALUES (1,'Selin','Arslan','Sigorta Danışmanı','05301112233',39500.00),(2,'Emre','Koç','Sigorta Danışmanı','05302223344',41000.00),(3,'Murat','Özkan','Hasar Eksperi','05303334455',48000.00),(4,'Deniz','Çelik','Hasar Eksperi','05304445566',46500.00),(5,'Burak','Aydın','Sigorta Danışmanı','05305556677',39000.00),(6,'Gamze','Yıldız','Müşteri Temsilcisi','05306667788',34000.00),(7,'Caner','Şen','Hasar Eksperi','05307778899',49000.00),(8,'Melis','Kurt','Sigorta Danışmanı','05308889900',39000.00),(9,'Tolga','Acar','Bölge Sorumlusu','05311112233',62000.00),(10,'Ece','Polat','Müşteri Temsilcisi','05312223344',33500.00),(11,'Onur','Yavuz','Hasar Eksperi','05313334455',47500.00),(12,'Seda','Öztürk','Sigorta Danışmanı','05314445566',41500.00),(13,'Kerem','Doğan','Poliçe Uzmanı','05315556677',43000.00),(14,'İrem','Kılıç','Müşteri Temsilcisi','05316667788',34500.00),(15,'Hakan','Güler','Hasar Eksperi','05317778899',47500.00);
/*!40000 ALTER TABLE `calisanlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hasarlar`
--

DROP TABLE IF EXISTS `hasarlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hasarlar` (
  `HasarID` int NOT NULL AUTO_INCREMENT,
  `PoliceID` int NOT NULL,
  `HasarTarihi` date NOT NULL,
  `HasarTuru` varchar(50) NOT NULL,
  `Aciklama` varchar(200) DEFAULT NULL,
  `HasarTutari` decimal(10,2) NOT NULL,
  `Durum` varchar(20) NOT NULL,
  PRIMARY KEY (`HasarID`),
  KEY `PoliceID` (`PoliceID`),
  CONSTRAINT `hasarlar_ibfk_1` FOREIGN KEY (`PoliceID`) REFERENCES `policeler` (`PoliceID`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hasarlar`
--

LOCK TABLES `hasarlar` WRITE;
/*!40000 ALTER TABLE `hasarlar` DISABLE KEYS */;
INSERT INTO `hasarlar` VALUES (1,1,'2026-08-20','Çarpma','Arka tampon ve bagaj kapağı değişimi',35000.00,'Onaylandı'),(2,2,'2026-09-12','Cam Hasarı','Ön cam taş sıçraması sonucu çatlak',9500.00,'Onaylandı'),(3,3,'2026-10-05','Çarpma','Sağ ön çamurluk boya ve düzeltme',14000.00,'İnceleniyor'),(4,5,'2026-06-14','Çarpma','Ön panjur ve far grubu değişimi',42000.00,'Onaylandı'),(5,6,'2026-08-03','Mini Onarım','Sol kapı göçük düzeltme işlemi',4500.00,'Onaylandı'),(6,7,'2026-09-19','Doğal Afet','Dolu yağışı sonrası tavan ve kaput göçükleri',28000.00,'Onaylandı'),(7,8,'2026-05-11','Cam Hasarı','Arka kelebek cam kırılması',5200.00,'Reddedildi'),(8,9,'2026-11-29','Çarpma','Park halinde sürtme kaynaklı sol arka kapı boyası',16500.00,'Onaylandı'),(9,10,'2026-11-04','Cam Hasarı','Ön cam silecek mekanizması ve cam değişimi',11200.00,'Onaylandı'),(10,12,'2026-11-15','Mini Onarım','Ön tampon alt ek çizik giderme',3800.00,'İnceleniyor'),(11,13,'2026-11-28','Çarpma','Kavşakta çarpışma sonucu ön kaput değişimi',54000.00,'İnceleniyor'),(12,14,'2026-07-09','Çarpma','Sağ yan ayna ve kapı sacı onarımı',12800.00,'Onaylandı'),(13,15,'2026-08-27','Doğal Afet','Su birikintisi kaynaklı alt muhafaza hasarı',19500.00,'Onaylandı'),(14,17,'2026-09-30','Cam Hasarı','Panoramik cam tavan çatlağı değişimi',31000.00,'Onaylandı'),(15,18,'2026-10-14','Çarpma','Arka stop lambası ve arka tampon onarımı',21500.00,'Onaylandı'),(16,19,'2026-11-02','Cam Hasarı','Sağ ön kapı camı kırılması',6400.00,'Onaylandı'),(17,20,'2026-11-18','Mini Onarım','Arka çamurluk lokal boya işlemi',4900.00,'İnceleniyor'),(18,21,'2026-12-01','Çarpma','Ön tampon ve radyatör ızgarası değişimi',27500.00,'İnceleniyor'),(19,1,'2026-11-10','Mini Onarım','Sağ arka kapı çizik rötuş işlemi',3200.00,'Onaylandı'),(20,5,'2026-10-08','Cam Hasarı','Ön cam çatlak tamiri',4100.00,'Onaylandı'),(21,9,'2026-12-03','Çarpma','Sol ön far ve çamurluk hasarı',33000.00,'İnceleniyor');
/*!40000 ALTER TABLE `hasarlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kaskopaketleri`
--

DROP TABLE IF EXISTS `kaskopaketleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kaskopaketleri` (
  `PaketID` int NOT NULL AUTO_INCREMENT,
  `PaketAdi` varchar(50) NOT NULL,
  `Fiyat` decimal(10,2) NOT NULL,
  `Aciklama` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`PaketID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kaskopaketleri`
--

LOCK TABLES `kaskopaketleri` WRITE;
/*!40000 ALTER TABLE `kaskopaketleri` DISABLE KEYS */;
INSERT INTO `kaskopaketleri` VALUES (1,'Zorunlu Trafik',4500.00,'Karşı tarafa verilen maddi hasarları karşılar.'),(2,'Dar Kasko',11000.00,'Çarpma, yanma ve çalınma teminatlarını kapsar.'),(3,'Genişletilmiş Kasko',18500.00,'Cam kırılması, doğal afet ve 7 gün ikame araç dahildir.'),(4,'Tam Kasko',26000.00,'Yetkili servis onarımı ve 15 gün ikame araç sunar.'),(5,'Doğal Afet Güvence Paketi',7800.00,'Sel, dolu, fırtına ve deprem hasarlarını karşılar.'),(6,'Filo Kasko Paketi',20500.00,'Birden fazla aracı olan müşterilere özel toplu pakettir.');
/*!40000 ALTER TABLE `kaskopaketleri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `musteriler`
--

DROP TABLE IF EXISTS `musteriler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musteriler` (
  `MusteriID` int NOT NULL AUTO_INCREMENT,
  `Tc_No` varchar(11) NOT NULL,
  `Ad` varchar(50) NOT NULL,
  `Soyad` varchar(50) NOT NULL,
  `Telefon` varchar(15) NOT NULL,
  `Sehir` varchar(50) NOT NULL,
  PRIMARY KEY (`MusteriID`),
  UNIQUE KEY `Tc_No` (`Tc_No`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musteriler`
--

LOCK TABLES `musteriler` WRITE;
/*!40000 ALTER TABLE `musteriler` DISABLE KEYS */;
INSERT INTO `musteriler` VALUES (1,'14829304712','Ahmet','Yılmaz','05329998877','İstanbul'),(2,'29384756104','Zeynep','Kaya','05418829104','Ankara'),(3,'38475619280','Mehmet','Demir','05056734419','İzmir'),(4,'47561928376','Elif','Şahin','05339120588','Bursa'),(5,'10133890839','Zeynep','Yılmaz','05001048219','Antalya'),(6,'20310518347','Kerem','Kaya','05002194560','Adana'),(7,'20341316475','Elif','Demir','05003821104','Konya'),(8,'20433218197','Mert','Şahin','05004759328','Gaziantep'),(9,'24893252881','Defne','Çelik','05005610873','Kocaeli'),(10,'27182278249','Emir','Yıldız','05006493295','Adana'),(11,'33884969653','Selin','Aydın','05007128641','Konya'),(12,'35534192833','Kaan','Özdemir','05008305712','Gaziantep'),(13,'38710122691','Miray','Arslan','05009056489','Kocaeli'),(14,'43150983931','Arda','Doğan','05001482937','Mersin'),(15,'61462704829','Caner','Kara','05005842316','Kayseri'),(16,'12345678900','Cem','Atalay','0551095000','Erzincan'),(17,'32885979681','Koray','Aydın','02167128636','İstanbul'),(18,'23385656118','Emel','Aydın','05218527143','Ankara'),(19,'38275609080','Mehmet','Tut','05156434914','İzmir'),(20,'17762925371','Sude','Koç','05339120588','Bursa'),(21,'10135810230','Zeynep','Özer','05251008111','Antalya');
/*!40000 ALTER TABLE `musteriler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `policeler`
--

DROP TABLE IF EXISTS `policeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `policeler` (
  `PoliceID` int NOT NULL AUTO_INCREMENT,
  `MusteriID` int NOT NULL,
  `AracID` int NOT NULL,
  `CalisanID` int NOT NULL,
  `PaketID` int NOT NULL,
  `BaslangicTarihi` date NOT NULL,
  `BitisTarihi` date NOT NULL,
  `ToplamUcret` decimal(10,2) NOT NULL,
  `Durum` varchar(20) NOT NULL,
  PRIMARY KEY (`PoliceID`),
  KEY `MusteriID` (`MusteriID`),
  KEY `AracID` (`AracID`),
  KEY `CalisanID` (`CalisanID`),
  KEY `PaketID` (`PaketID`),
  CONSTRAINT `policeler_ibfk_1` FOREIGN KEY (`MusteriID`) REFERENCES `musteriler` (`MusteriID`),
  CONSTRAINT `policeler_ibfk_2` FOREIGN KEY (`AracID`) REFERENCES `araclar` (`AracID`),
  CONSTRAINT `policeler_ibfk_3` FOREIGN KEY (`CalisanID`) REFERENCES `calisanlar` (`CalisanID`),
  CONSTRAINT `policeler_ibfk_4` FOREIGN KEY (`PaketID`) REFERENCES `kaskopaketleri` (`PaketID`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `policeler`
--

LOCK TABLES `policeler` WRITE;
/*!40000 ALTER TABLE `policeler` DISABLE KEYS */;
INSERT INTO `policeler` VALUES (1,1,1,1,4,'2026-03-01','2027-03-01',26000.00,'Aktif'),(2,2,2,2,3,'2026-05-15','2027-05-15',18500.00,'Aktif'),(3,3,3,1,2,'2026-01-10','2027-01-10',11000.00,'Aktif'),(4,4,4,2,1,'2025-06-01','2026-06-01',4500.00,'Süresi Doldu'),(5,5,5,5,4,'2026-04-10','2027-04-10',26000.00,'Aktif'),(6,6,6,6,4,'2026-06-20','2027-06-20',26000.00,'Aktif'),(7,7,7,8,4,'2025-07-01','2026-07-01',26000.00,'İptal'),(8,8,8,9,5,'2026-02-14','2027-02-14',7800.00,'Aktif'),(9,9,9,10,6,'2026-08-05','2027-08-05',20500.00,'Aktif'),(10,10,10,12,5,'2026-09-01','2027-09-01',7800.00,'Aktif'),(11,11,11,13,5,'2025-08-12','2026-08-12',7800.00,'Süresi Doldu'),(12,12,12,14,6,'2026-10-10','2027-10-10',20500.00,'Aktif'),(13,13,13,1,6,'2026-12-30','2027-12-30',20500.00,'Aktif'),(14,14,14,2,4,'2025-03-18','2026-03-18',26000.00,'İptal'),(15,15,15,5,4,'2026-04-25','2027-04-25',26000.00,'Aktif'),(16,16,16,6,4,'2026-05-30','2027-05-30',26000.00,'Aktif'),(17,17,17,8,3,'2025-06-12','2026-06-12',18500.00,'İptal'),(18,18,18,9,1,'2026-07-19','2027-07-19',4500.00,'Aktif'),(19,19,19,12,2,'2025-08-22','2026-08-22',11000.00,'Süresi Doldu'),(20,20,20,13,1,'2025-09-15','2026-09-15',4500.00,'Süresi Doldu'),(21,21,21,14,3,'2026-10-28','2027-10-28',18500.00,'Aktif');
/*!40000 ALTER TABLE `policeler` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 17:50:49
