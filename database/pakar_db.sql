-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: pakar_db
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Current Database: `pakar_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `pakar_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `pakar_db`;

--
-- Table structure for table `aturan`
--

DROP TABLE IF EXISTS `aturan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aturan` (
  `penyakitId` tinyint NOT NULL,
  `gejalaId` tinyint NOT NULL,
  PRIMARY KEY (`penyakitId`,`gejalaId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aturan`
--

LOCK TABLES `aturan` WRITE;
/*!40000 ALTER TABLE `aturan` DISABLE KEYS */;
INSERT INTO `aturan` VALUES (1,1),(1,5),(1,8),(1,9),(2,1),(2,2),(2,4),(2,5),(3,6),(3,8),(4,1),(4,8),(4,9),(5,2),(5,3),(6,7),(6,8),(7,1),(7,9),(7,10),(8,1),(8,2),(8,3),(9,1),(9,11),(10,9),(11,12),(12,1),(12,2),(12,3);
/*!40000 ALTER TABLE `aturan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gejala`
--

DROP TABLE IF EXISTS `gejala`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gejala` (
  `gejalaId` tinyint NOT NULL AUTO_INCREMENT,
  `nm_gejala` varchar(255) NOT NULL,
  PRIMARY KEY (`gejalaId`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gejala`
--

LOCK TABLES `gejala` WRITE;
/*!40000 ALTER TABLE `gejala` DISABLE KEYS */;
INSERT INTO `gejala` VALUES (1,'Demam tinggi'),(2,'Batuk berdahak'),(3,'Sesak napas'),(4,'Pilek'),(5,'Nyeri otot'),(6,'Buang air besar cair'),(7,'Nyeri ulu hati'),(8,'Mual dan muntah'),(9,'Sakit kepala'),(10,'Menggigil'),(11,'Bintik merah berisi cairan gatal'),(12,'Sering haus dan buang air kecil'),(14,'OAMAGAAAAA');
/*!40000 ALTER TABLE `gejala` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hasil_konsultasi`
--

DROP TABLE IF EXISTS `hasil_konsultasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hasil_konsultasi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `penyakitId` tinyint NOT NULL,
  `nm_pasien` varchar(100) DEFAULT 'Pasien',
  `tgl_konsultasi` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hasil_konsultasi`
--

LOCK TABLES `hasil_konsultasi` WRITE;
/*!40000 ALTER TABLE `hasil_konsultasi` DISABLE KEYS */;
INSERT INTO `hasil_konsultasi` VALUES (1,2,'Pasien','2026-12-26'),(2,2,'Pasien','2026-12-26');
/*!40000 ALTER TABLE `hasil_konsultasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pasien`
--

DROP TABLE IF EXISTS `pasien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pasien` (
  `kd_pasien` int NOT NULL AUTO_INCREMENT,
  `nm_pasien` varchar(100) NOT NULL,
  `jk` enum('L','P') NOT NULL DEFAULT 'L',
  `umur` tinyint unsigned NOT NULL DEFAULT '0',
  `alamat` varchar(200) DEFAULT '',
  `tgl_daftar` date NOT NULL,
  PRIMARY KEY (`kd_pasien`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pasien`
--

LOCK TABLES `pasien` WRITE;
/*!40000 ALTER TABLE `pasien` DISABLE KEYS */;
/*!40000 ALTER TABLE `pasien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengguna`
--

DROP TABLE IF EXISTS `pengguna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengguna` (
  `userId` int NOT NULL AUTO_INCREMENT,
  `userName` varchar(50) NOT NULL,
  `userPassword` varchar(100) NOT NULL,
  PRIMARY KEY (`userId`),
  UNIQUE KEY `userName` (`userName`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengguna`
--

LOCK TABLES `pengguna` WRITE;
/*!40000 ALTER TABLE `pengguna` DISABLE KEYS */;
INSERT INTO `pengguna` VALUES (1,'admin','240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9');
/*!40000 ALTER TABLE `pengguna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penyakit`
--

DROP TABLE IF EXISTS `penyakit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penyakit` (
  `penyakitId` tinyint NOT NULL AUTO_INCREMENT,
  `nm_penyakit` varchar(255) NOT NULL,
  `penyebab` varchar(255) DEFAULT NULL,
  `diagnosa` varchar(255) DEFAULT NULL,
  `pengobatan` varchar(255) DEFAULT NULL,
  `pencegahan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`penyakitId`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penyakit`
--

LOCK TABLES `penyakit` WRITE;
/*!40000 ALTER TABLE `penyakit` DISABLE KEYS */;
INSERT INTO `penyakit` VALUES (2,'Influenza (Flu)','Virus Influenza','Demam, batuk, pilek, dan nyeri otot','Istirahat cukup, banyak minum air, dan obat penurun demam','Rajin cuci tangan dan vaksinasi flu'),(3,'Diare Akut','Infeksi bakteri, virus, atau parasit dari makanan/minuman tercemar','Buang air besar cair lebih dari 3 kali sehari','Minum oralit, cairan yang cukup, dan suplemen zinc','Menjaga kebersihan makanan dan mencuci tangan sebelum makan'),(4,'Demam Tifoid (Tipes)','Bakteri Salmonella typhi','Demam tinggi naik turun, lemas, mual, dan sakit perut','Antibiotik sesuai resep dokter, istirahat total, dan makanan lunak','Konsumsi air dan makanan matang serta jaga sanitasi'),(5,'Asma','Peradangan saluran napas dipicu debu, asap, atau udara dingin','Sesak napas, batuk, dan bunyi mengi saat bernapas','Gunakan inhaler pelega sesuai anjuran dokter','Hindari pemicu seperti asap rokok dan debu'),(6,'Gastritis (Maag)','Iritasi lambung akibat telat makan, makanan pedas, atau asam lambung tinggi','Nyeri ulu hati, mual, kembung, dan cepat kenyang','Obat antasida atau penghambat asam lambung','Makan teratur dan hindari makanan terlalu pedas/asam'),(7,'Malaria','Parasit Plasmodium dari gigitan nyamuk Anopheles','Demam berkala, menggigil, berkeringat, dan sakit kepala','Obat antimalaria dari dokter dan pemantauan kondisi','Gunakan kelambu, losion antinyamuk, dan bersihkan genangan air'),(8,'Tuberkulosis (TBC)','Bakteri Mycobacterium tuberculosis','Batuk berdahak lebih dari 2 minggu, demam ringan, dan berat badan turun','Terapi obat anti-TBC rutin selama minimal 6 bulan','Vaksin BCG, ventilasi rumah baik, dan etika batuk'),(9,'Cacar Air','Virus Varicella-zoster','Demam ringan dan muncul bintik merah berisi cairan yang gatal','Istirahat, losion kalamin pereda gatal, dan penurun demam','Vaksinasi varicella dan hindari kontak dengan penderita'),(10,'Hipertensi','Tekanan darah tinggi akibat pola makan tinggi garam, stres, atau genetik','Sering tanpa gejala, terkadang pusing atau tengkuk terasa berat','Obat penurun tekanan darah rutin dan kontrol ke dokter','Kurangi garam, olahraga teratur, dan kelola stres'),(11,'Diabetes Melitus','Gangguan produksi atau kerja hormon insulin','Sering haus, sering buang air kecil, cepat lapar, dan lemas','Pengaturan pola makan, obat antidiabetes atau insulin','Batasi gula, jaga berat badan ideal, dan olahraga rutin'),(12,'Pneumonia','Infeksi bakteri Streptococcus pneumoniae, virus, atau jamur pada paru-paru','Demam tinggi, batuk berdahak, sesak napas, dan nyeri dada saat bernapas','Antibiotik sesuai resep dokter, istirahat cukup, dan cairan yang cukup','Vaksinasi pneumokokus, hindari asap rokok, dan rajin cuci tangan');
/*!40000 ALTER TABLE `penyakit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'pakar_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-26 15:19:24
-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: pakar_db
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `taturan`
--

DROP TABLE IF EXISTS `taturan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taturan` (
  `gejalaId` tinyint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tpenyakit`
--

DROP TABLE IF EXISTS `tpenyakit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tpenyakit` (
  `penyakitId` tinyint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-26 15:19:24
