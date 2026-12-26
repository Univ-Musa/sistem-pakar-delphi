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
INSERT INTO `aturan` VALUES (1,1),(1,5),(1,8),(1,9),(2,1),(2,2),(2,4),(2,5),(3,6),(3,8),(4,1),(4,8),(4,9),(5,2),(5,3),(6,7),(6,8),(7,1),(7,9),(7,10),(8,1),(8,2),(8,3),(9,1),(9,11),(10,9),(11,12),(12,1),(12,2),(12,3),(13,1),(13,5),(13,35),(13,36),(14,1),(14,2),(14,4),(14,15),(14,16),(15,1),(15,17),(15,18),(16,1),(16,9),(16,17),(17,17),(17,18),(17,46),(18,1),(18,9),(18,19),(19,4),(19,16),(19,43),(19,44),(20,4),(20,9),(20,44),(20,45),(21,1),(21,2),(21,3),(21,27),(22,7),(22,8),(22,24),(22,38),(23,7),(23,8),(23,38),(23,52),(24,8),(24,27),(24,28),(24,29),(25,27),(25,28),(25,29),(25,33),(26,1),(26,12),(26,30),(27,8),(27,30),(27,31),(28,8),(28,27),(28,29),(28,32),(29,9),(29,25),(29,27),(29,49),(30,8),(30,9),(30,51),(31,8),(31,19),(31,26),(32,3),(32,24),(32,25),(32,34),(33,3),(33,25),(33,26),(33,27),(34,15),(34,22),(34,23),(35,5),(35,22),(35,23),(36,15),(36,20),(36,21),(37,15),(37,20),(37,43),(38,16),(38,20),(38,51),(39,12),(39,27),(39,39),(40,40),(40,51),(41,9),(41,16),(41,40),(42,25),(42,27),(42,41),(42,42),(43,9),(43,27),(43,41),(43,50),(44,9),(44,41),(44,50),(45,8),(45,37),(45,38),(46,17),(46,27),(46,48),(47,1),(47,3),(47,9),(47,46),(48,3),(48,43),(48,46),(48,47),(49,25),(49,33),(49,41),(49,42),(50,27),(50,49),(51,15),(51,23),(51,27),(51,49),(52,15),(52,20),(52,70),(53,20),(53,21),(53,54),(54,20),(54,53),(55,1),(55,20),(55,55),(56,15),(56,56),(57,20),(57,21),(57,57),(58,1),(58,27),(58,58),(59,1),(59,4),(59,15),(59,16),(60,1),(60,9),(60,17),(60,59),(61,27),(61,33),(61,60),(62,6),(62,8),(62,27),(62,38),(63,8),(63,15),(63,20),(64,7),(64,38),(64,52),(65,27),(65,37),(65,62),(66,1),(66,8),(66,61),(67,9),(67,39),(67,50),(68,27),(68,40),(68,69),(69,27),(69,29),(69,68),(69,69),(70,5),(70,9),(70,27),(70,38),(71,5),(71,22),(71,71),(72,5),(72,39),(72,67),(73,16),(73,19),(73,66),(74,9),(74,63),(74,64),(75,48),(75,64),(76,16),(76,20),(76,65),(77,20),(77,21),(77,49),(78,57),(78,72),(79,1),(79,2),(79,4),(79,17),(79,44),(80,1),(80,9),(80,44),(80,45),(81,16),(81,20),(81,43),(81,44);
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
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gejala`
--

LOCK TABLES `gejala` WRITE;
/*!40000 ALTER TABLE `gejala` DISABLE KEYS */;
INSERT INTO `gejala` VALUES (1,'Demam tinggi'),(2,'Batuk berdahak'),(3,'Sesak napas'),(4,'Pilek'),(5,'Nyeri otot'),(6,'Buang air besar cair'),(7,'Nyeri ulu hati'),(8,'Mual dan muntah'),(9,'Sakit kepala'),(10,'Menggigil'),(11,'Bintik merah berisi cairan gatal'),(12,'Sering haus dan buang air kecil'),(15,'Ruam merah di kulit'),(16,'Mata merah dan berair'),(17,'Sakit tenggorokan'),(18,'Suara serak'),(19,'Telinga nyeri atau berdenging'),(20,'Gatal pada kulit'),(21,'Kulit bersisik dan kering'),(22,'Pembengkakan sendi'),(23,'Nyeri sendi dan kaku pagi hari'),(24,'Nyeri dada sebelah kiri'),(25,'Jantung berdebar kencang'),(26,'Pusing berputar (vertigo)'),(27,'Lemas dan mudah lelah'),(28,'Kulit dan mata menguning'),(29,'Urine berwarna gelap'),(30,'Nyeri saat buang air kecil'),(31,'Nyeri pinggang hebat'),(32,'Kaki dan pergelangan bengkak'),(33,'Berat badan turun drastis'),(34,'Keringat dingin di malam hari'),(35,'Mimisan atau gusi berdarah'),(36,'Bintik merah tidak hilang saat ditekan'),(37,'Sembelit atau susah BAB'),(38,'Perut kembung dan sering bersendawa'),(39,'Kesemutan di tangan atau kaki'),(40,'Penglihatan kabur'),(41,'Susah tidur (insomnia)'),(42,'Cemas berlebihan'),(43,'Bersin-bersin di pagi hari'),(44,'Hidung tersumbat'),(45,'Wajah nyeri saat menunduk'),(46,'Batuk kering tanpa dahak'),(47,'Napas berbunyi mengi'),(48,'Sariawan di mulut berulang'),(49,'Rambut rontok berlebihan'),(50,'Kaku leher dan bahu'),(51,'Peka terhadap cahaya dan suara'),(52,'Mual saat perut kosong'),(53,'Bercak putih atau coklat bersisik di kulit'),(54,'Luka melingkar gatal di kulit'),(55,'Benjolan merah nyeri berisi nanah'),(56,'Bintik/komedo meradang di wajah'),(57,'Gatal dan kulit pecah-pecah di sela jari kaki'),(58,'Lepuhan kecil nyeri mengikuti satu sisi tubuh'),(59,'Bengkak nyeri di pipi/bawah telinga'),(60,'Gatal di sekitar dubur terutama malam hari'),(61,'Nyeri perut kanan bawah'),(62,'BAB berdarah atau benjolan di anus'),(63,'Gigi berlubang nyeri berdenyut'),(64,'Gusi bengkak dan mudah berdarah'),(65,'Benjolan merah nyeri di kelopak mata'),(66,'Wajah miring satu sisi tiba-tiba'),(67,'Kram atau kaku otot tiba-tiba'),(68,'Bibir kering, mulut kering, dan jarang BAK'),(69,'Pusing saat berdiri dari duduk/jongkok'),(70,'Gatal meningkat di malam hari (sela jari/lipatan)'),(71,'Bercak merah bengkak pada sendi/otot setelah cedera'),(72,'Kuku berubah warna kuning, tebal, dan rapuh');
/*!40000 ALTER TABLE `gejala` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penyakit`
--

LOCK TABLES `penyakit` WRITE;
/*!40000 ALTER TABLE `penyakit` DISABLE KEYS */;
INSERT INTO `penyakit` VALUES (2,'Influenza (Flu)','Virus Influenza','Demam, batuk, pilek, dan nyeri otot','Istirahat cukup, banyak minum air, dan obat penurun demam','Rajin cuci tangan dan vaksinasi flu'),(3,'Diare Akut','Infeksi bakteri, virus, atau parasit dari makanan/minuman tercemar','Buang air besar cair lebih dari 3 kali sehari','Minum oralit, cairan yang cukup, dan suplemen zinc','Menjaga kebersihan makanan dan mencuci tangan sebelum makan'),(4,'Demam Tifoid (Tipes)','Bakteri Salmonella typhi','Demam tinggi naik turun, lemas, mual, dan sakit perut','Antibiotik sesuai resep dokter, istirahat total, dan makanan lunak','Konsumsi air dan makanan matang serta jaga sanitasi'),(5,'Asma','Peradangan saluran napas dipicu debu, asap, atau udara dingin','Sesak napas, batuk, dan bunyi mengi saat bernapas','Gunakan inhaler pelega sesuai anjuran dokter','Hindari pemicu seperti asap rokok dan debu'),(6,'Gastritis (Maag)','Iritasi lambung akibat telat makan, makanan pedas, atau asam lambung tinggi','Nyeri ulu hati, mual, kembung, dan cepat kenyang','Obat antasida atau penghambat asam lambung','Makan teratur dan hindari makanan terlalu pedas/asam'),(7,'Malaria','Parasit Plasmodium dari gigitan nyamuk Anopheles','Demam berkala, menggigil, berkeringat, dan sakit kepala','Obat antimalaria dari dokter dan pemantauan kondisi','Gunakan kelambu, losion antinyamuk, dan bersihkan genangan air'),(8,'Tuberkulosis (TBC)','Bakteri Mycobacterium tuberculosis','Batuk berdahak lebih dari 2 minggu, demam ringan, dan berat badan turun','Terapi obat anti-TBC rutin selama minimal 6 bulan','Vaksin BCG, ventilasi rumah baik, dan etika batuk'),(9,'Cacar Air','Virus Varicella-zoster','Demam ringan dan muncul bintik merah berisi cairan yang gatal','Istirahat, losion kalamin pereda gatal, dan penurun demam','Vaksinasi varicella dan hindari kontak dengan penderita'),(10,'Hipertensi','Tekanan darah tinggi akibat pola makan tinggi garam, stres, atau genetik','Sering tanpa gejala, terkadang pusing atau tengkuk terasa berat','Obat penurun tekanan darah rutin dan kontrol ke dokter','Kurangi garam, olahraga teratur, dan kelola stres'),(11,'Diabetes Melitus','Gangguan produksi atau kerja hormon insulin','Sering haus, sering buang air kecil, cepat lapar, dan lemas','Pengaturan pola makan, obat antidiabetes atau insulin','Batasi gula, jaga berat badan ideal, dan olahraga rutin'),(12,'Pneumonia','Infeksi bakteri Streptococcus pneumoniae, virus, atau jamur pada paru-paru','Demam tinggi, batuk berdahak, sesak napas, dan nyeri dada saat bernapas','Antibiotik sesuai resep dokter, istirahat cukup, dan cairan yang cukup','Vaksinasi pneumokokus, hindari asap rokok, dan rajin cuci tangan'),(13,'Demam Berdarah Dengue (DBD)','Virus Dengue dari nyamuk Aedes aegypti','Demam tinggi mendadak, nyeri otot, mimisan, dan bintik merah','Terapi cairan, parasetamol, dan pantau trombosit','3M Plus dan gunakan kelambu/antinyamuk'),(14,'Campak','Virus Measles','Demam tinggi, ruam merah menyebar, mata merah, batuk, dan pilek','Vitamin A, istirahat, cairan cukup, dan penurun demam','Imunisasi MR/MMR lengkap'),(15,'Faringitis (Radang Tenggorokan)','Infeksi virus atau bakteri Streptococcus','Sakit tenggorokan, demam, dan suara serak','Kumur air garam hangat, obat pereda nyeri, antibiotik jika bakteri','Cuci tangan dan hindari minuman terlalu dingin'),(16,'Tonsilitis (Amandel)','Infeksi virus atau bakteri pada amandel','Sakit tenggorokan hebat, demam, dan sulit menelan','Istirahat, cairan hangat, obat antiinflamasi/antibiotik','Jaga kebersihan mulut dan hindari makanan berminyak'),(17,'Laringitis','Peradangan pita suara akibat virus atau teriak berlebih','Suara serak, batuk kering, dan sakit tenggorokan','Istirahatkan pita suara, humidifier, dan banyak minum air','Hindari merokok dan berteriak terlalu keras'),(18,'Otitis Media (Infeksi Telinga)','Infeksi bakteri/virus pada telinga tengah','Telinga nyeri, demam, dan pendengaran berkurang','Tetes telinga, pereda nyeri, dan antibiotik bila perlu','Hindari mengorek telinga dan jaga telinga tetap kering'),(19,'Rinitis Alergi','Reaksi alergi terhadap debu, serbuk sari, atau udara dingin','Bersin-bersin pagi hari, pilek, hidung tersumbat, mata berair','Antihistamin dan semprotan hidung kortikosteroid','Hindari alergen dan bersihkan kamar rutin'),(20,'Sinusitis','Peradangan rongga sinus akibat infeksi atau alergi','Wajah nyeri saat menunduk, hidung tersumbat, sakit kepala, pilek','Dekongestan, irigasi saline, dan antibiotik jika bakteri','Jaga kelembapan udara dan tangani alergi dini'),(21,'Bronkitis Akut','Infeksi virus pada saluran bronkus','Batuk berdahak, sesak napas ringan, lemas, dan demam ringan','Istirahat, banyak minum air hangat, dan ekspektoran','Hindari asap rokok dan pakai masker'),(22,'GERD (Asam Lambung Naik)','Melemahnya katup antara lambung dan kerongkongan','Perut kembung, nyeri ulu hati, mual, dan dada terasa panas','Antasida, PPI, dan makan porsi kecil teratur','Hindari langsung berbaring setelah makan'),(23,'Tukak Lambung','Infeksi Helicobacter pylori atau obat antiinflamasi','Nyeri ulu hati berat, mual saat perut kosong, dan kembung','Obat PPI dan eradikasi H. pylori','Hindari NSAID berlebih, alkohol, dan stres'),(24,'Hepatitis A','Virus Hepatitis A dari makanan/air tercemar','Kulit dan mata menguning, urine gelap, lemas, dan mual','Istirahat total, nutrisi cukup, dan hindari alkohol','Vaksin Hepatitis A dan cuci tangan pakai sabun'),(25,'Hepatitis B','Virus Hepatitis B melalui darah atau cairan tubuh','Mata menguning, urine gelap, lemas, dan berat badan turun','Antivirus sesuai anjuran dokter spesialis','Vaksinasi Hepatitis B dan hindari jarum bersama'),(26,'Infeksi Saluran Kemih (ISK)','Bakteri E. coli masuk ke saluran kemih','Nyeri saat buang air kecil, sering BAK, dan demam ringan','Antibiotik sesuai resep dan perbanyak minum air putih','Jangan menahan kencing dan jaga kebersihan area intim'),(27,'Batu Ginjal','Penumpukan mineral dan garam di dalam ginjal','Nyeri pinggang hebat, nyeri saat BAK, dan mual','Pereda nyeri, banyak minum air, atau tindakan ESWL','Minum air cukup dan kurangi garam/oksalat berlebih'),(28,'Gagal Ginjal Kronis','Komplikasi diabetes, hipertensi, atau infeksi ginjal lama','Kaki bengkak, lemas, urine gelap/berkurang, dan mual','Kontrol tekanan darah/gula, diet rendah garam, cuci darah bila lanjut','Kontrol rutin gula darah dan tekanan darah'),(29,'Anemia','Kekurangan zat besi, vitamin B12, atau perdarahan','Lemas, sakit kepala, jantung berdebar, dan rambut rontok','Suplemen zat besi, vitamin B12, dan asam folat','Konsumsi makanan kaya zat besi (bayam, hati, daging)'),(30,'Migrain','Perubahan saraf dan pembuluh darah otak','Sakit kepala sebelah, peka cahaya/suara, dan mual','Obat pereda nyeri/triptan dan istirahat di ruang gelap','Tidur teratur, kelola stres, dan hindari pemicu'),(31,'Vertigo (BPPV)','Gangguan keseimbangan di telinga dalam','Pusing berputar, mual, dan telinga berdenging','Obat antivertigo dan latihan manuver Epley','Bangun perlahan dari posisi tidur'),(32,'Penyakit Jantung Koroner','Penyempitan pembuluh darah jantung akibat plak','Nyeri dada kiri, sesak napas, jantung berdebar, dan keringat dingin','Obat pengencer darah, statin, atau pemasangan ring','Olahraga rutin, stop merokok, dan diet rendah lemak'),(33,'Aritmia Jantung','Gangguan sistem kelistrikan jantung','Jantung berdebar kencang, lemas, sesak napas, dan pusing','Obat pengatur irama jantung atau ablasi','Kurangi kafein, alkohol, dan kelola stres'),(34,'Asam Urat (Gout)','Penumpukan kristal asam urat di sendi','Pembengkakan sendi, nyeri sendi mendadak, terutama jempol kaki','Obat antiinflamasi dan penurun asam urat','Hindari jeroan, seafood berlebih, dan alkohol'),(35,'Osteoarthritis (Pengapuran Sendi)','Kerusakan tulang rawan sendi akibat usia/beban','Nyeri sendi dan kaku pagi hari serta pembengkakan ringan','Fisioterapi, pereda nyeri, dan jaga berat badan','Olahraga ringan teratur dan jaga postur tubuh'),(36,'Eksim (Dermatitis Atopik)','Faktor genetik, kulit kering, dan pemicu alergi','Gatal pada kulit, ruam merah, kulit kering bersisik','Pelembap rutin dan salep kortikosteroid ringan','Hindari sabun keras dan jaga kelembapan kulit'),(37,'Urtikaria (Biduran)','Reaksi alergi makanan, obat, atau suhu','Bentol/ruam merah dan gatal pada kulit mendadak','Antihistamin dan kompres dingin','Kenali dan hindari pemicu alergi'),(38,'Konjungtivitis (Sakit Mata)','Infeksi virus/bakteri atau alergi pada mata','Mata merah dan berair, gatal, serta kotoran mata','Tetes mata sesuai penyebab dan kompres hangat/dingin','Jangan mengucek mata dan jangan berbagi handuk'),(39,'Neuropati Perifer','Kerusakan saraf tepi akibat diabetes atau kurang vitamin B','Kesemutan di tangan/kaki, lemas, dan nyeri terbakar','Vitamin neurotropik dan kontrol penyakit dasar','Kontrol gula darah dan hindari alkohol'),(40,'Katarak','Kekeruhan lensa mata akibat usia atau diabetes','Penglihatan kabur dan peka terhadap cahaya','Operasi penggantian lensa mata','Gunakan kacamata anti-UV dan kontrol gula darah'),(41,'Glaukoma','Tekanan bola mata meningkat merusak saraf optik','Penglihatan kabur, sakit kepala, dan nyeri mata','Tetes mata penurun tekanan bola mata atau laser','Pemeriksaan mata rutin setelah usia 40 tahun'),(42,'Gangguan Kecemasan (Anxiety)','Faktor stres kronis, biologis, dan lingkungan','Cemas berlebihan, susah tidur, jantung berdebar, dan lemas','Psikoterapi (CBT), relaksasi, dan obat bila perlu','Latihan pernapasan, olahraga, dan istirahat cukup'),(43,'Insomnia Kronis','Stres, pola tidur buruk, atau konsumsi kafein berlebih','Susah tidur, lemas siang hari, sakit kepala, dan kaku leher','Terapi perilaku kognitif tidur (CBT-I)','Tidur & bangun jam teratur, hindari gawai sebelum tidur'),(44,'Tension Headache (Sakit Kepala Tegang)','Ketegangan otot leher, bahu, dan stres','Sakit kepala seperti diikat, kaku leher dan bahu','Pereda nyeri ringan, kompres hangat, dan peregangan','Istirahat berkala saat bekerja di depan komputer'),(45,'Konstipasi (Sembelit Kronis)','Kurang serat, kurang cairan, atau kurang gerak','Sembelit susah BAB, perut kembung, dan tidak nyaman','Perbanyak serat/air, pencahar ringan bila perlu','Konsumsi buah, sayur, dan olahraga rutin'),(46,'Sariawan (Stomatitis Aftosa)','Stres, cedera tergigit, atau kurang vitamin C/B','Sariawan di mulut berulang dan perih saat makan','Obat kumur antiseptik atau salep oral kortikosteroid','Jaga kebersihan mulut dan konsumsi vitamin'),(47,'Pneumonia Atipikal','Infeksi Mycoplasma atau Chlamydophila','Batuk kering tanpa dahak, demam ringan, sesak, dan sakit kepala','Antibiotik makrolida dan istirahat cukup','Vaksinasi, etika batuk, dan gizi seimbang'),(48,'Asma Alergi','Paparan debu, asap, atau bulu hewan pada saluran napas','Napas berbunyi mengi, sesak napas, batuk kering, bersin-bersin','Inhaler pelega dan pengontrol jangka panjang','Hindari debu, asap rokok, dan bulu hewan'),(49,'Hipertiroidisme','Kelebihan hormon tiroid dalam tubuh','Jantung berdebar, berat badan turun drastis, susah tidur, cemas','Obat antitiroid atau terapi dokter spesialis','Pemeriksaan hormon tiroid rutin bila bergejala'),(50,'Alopecia (Kerontokan Rambut)','Stres, gangguan nutrisi, atau anemia','Rambut rontok berlebihan disertai lemas','Suplemen nutrisi rambut dan penanganan penyebab dasar','Makan bergizi seimbang dan kelola stres'),(51,'Lupus (SLE)','Penyakit autoimun menyerang jaringan tubuh','Ruam merah di kulit, nyeri sendi, lemas, dan rambut rontok','Kortikosteroid dan imunosupresan dari dokter','Hindari paparan sinar matahari langsung berlebih'),(52,'Kudis (Scabies)','Tungau Sarcoptes scabiei menular lewat kontak kulit/seprai','Gatal hebat malam hari di sela jari, pergelangan, dan lipatan','Salep permetrin 5% sesuai resep dokter untuk sekeluarga','Cuci seprai/pakaian air panas dan jaga kebersihan kamar'),(53,'Kurap (Tinea Corporis)','Infeksi jamur dermatofita di kulit','Ruam melingkar berbatas tegas, gatal, dan bersisik','Salep antijamur (klotrimazol/mikonazol) rutin 2ÔÇô4 minggu','Jaga kulit tetap kering dan jangan berbagi handuk'),(54,'Panu (Tinea Versicolor)','Pertumbuhan berlebih jamur Malassezia akibat lembap/keringat','Bercak putih/coklat halus bersisik di punggung, dada, atau leher','Salep/sampo antijamur (ketokonazol/selenium sulfida)','Ganti baju basah keringat segera dan mandi rutin'),(55,'Bisul (Furunkel)','Infeksi bakteri Staphylococcus pada folikel rambut','Benjolan merah hangat nyeri berisi nanah yang membesar','Kompres hangat, jaga kebersihan, salep/antibiotik dokter','Jangan memencet bisul dan jaga kebersihan kulit'),(56,'Jerawat (Acne Vulgaris)','Sumbatan pori minyak berlebih, sel kulit mati, dan bakteri','Bintik komedo, papul, atau pustul meradang di wajah/punggung','Cuci muka lembut, benzoyl peroxide/retinoid ringan','Hindari memencet jerawat dan kurangi makanan berminyak'),(57,'Kutu Air (Tinea Pedis)','Infeksi jamur di kaki yang lembap dan tertutup','Gatal, kulit mengelupas/pecah di sela jari kaki','Salep antijamur kaki dan bedak antijamur','Keringkan sela jari kaki dan pakai kaus kaki bersih'),(58,'Herpes Zoster (Cacar Api)','Reaktivasi virus Varicella-zoster di saraf','Lepuhan nyeri panas berjejer di satu sisi tubuh','Antivirus (asiklovir) dalam 72 jam pertama dan pereda nyeri','Jaga daya tahan tubuh dan vaksinasi zoster'),(59,'Rubella (Campak Jerman)','Virus Rubella menular lewat percikan napas','Demam ringan, ruam merah halus dari wajah ke badan, mata merah','Istirahat, cairan cukup, dan obat penurun demam','Imunisasi MR/MMR'),(60,'Gondongan (Mumps)','Virus Paramyxovirus menyerang kelenjar ludah parotis','Bengkak nyeri di pipi/bawah telinga, demam, sakit kepala','Istirahat, kompres hangat/dingin, makanan lunak, pereda nyeri','Imunisasi MMR dan hindari berbagi alat makan'),(61,'Cacingan','Telur cacing kremi/gelang masuk lewat makanan/tangan kotor','Gatal sekitar dubur malam hari, lemas, berat badan turun','Obat cacing (pirantel pamoat/albendazol) sesuai dosis','Cuci tangan pakai sabun, potong kuku, pakai alas kaki'),(62,'Keracunan Makanan','Makanan/minuman tercemar bakteri atau racun','Mual, muntah, diare mendadak, kram perut setelah makan','Oralit, cairan cukup, istirahat, ke dokter jika dehidrasi berat','Pastikan makanan matang sempurna dan simpan dengan benar'),(63,'Alergi Makanan','Reaksi imun terhadap makanan tertentu (udang, telur, kacang)','Gatal, ruam/bentol merah, mual, atau sesak ringan','Antihistamin; segera ke IGD jika sesak berat/bengkak bibir','Hindari makanan pemicu alergi'),(64,'Dispepsia (Maag Fungsional)','Pola makan tidak teratur, stres, kopi, atau makanan pedas','Nyeri ulu hati, perut kembung, mual saat perut kosong','Antasida, makan porsi kecil teratur, kelola stres','Hindari telat makan, kopi berlebih, dan makanan asam'),(65,'Wasir (Hemoroid)','Tekanan berlebih di pembuluh darah anus akibat mengejan','BAB berdarah segar atau benjolan nyeri di anus','Salep wasir, rendam air hangat, perbanyak serat & air','Jangan mengejan lama dan jangan sering duduk terlalu lama'),(66,'Usus Buntu (Apendisitis)','Sumbatan dan infeksi pada usus buntu','Nyeri perut kanan bawah makin hebat, demam, mual/muntah','Segera periksa dokter/IGD (umumnya tindakan operasi)','Konsumsi makanan berserat tinggi'),(67,'Kolesterol Tinggi (Dislipidemia)','Pola makan tinggi lemak jenuh, jarang olahraga, atau genetik','Sering tanpa gejala, kadang kaku leher/bahu dan kesemutan','Obat statin bila perlu, diet rendah lemak, olahraga teratur','Kurangi gorengan, santan kental, dan cek lab rutin'),(68,'Hipotensi (Darah Rendah)','Dehidrasi, kurang istirahat, atau perubahan posisi cepat','Pusing saat berdiri, lemas, penglihatan berkunang/kabur','Minum air cukup, makan teratur, bangun perlahan','Cukupi cairan harian dan asupan gizi seimbang'),(69,'Dehidrasi','Kekurangan cairan tubuh akibat diare, muntah, atau cuaca panas','Bibir/mulut kering, jarang BAK, urine gelap, lemas, pusing','Oralit atau air minum bertahap; infus bila dehidrasi berat','Minum minimal 8 gelas air per hari'),(70,'Masuk Angin (Mialgia Viral)','Kelelahan, kurang tidur, atau infeksi virus ringan','Nyeri otot, kembung, sakit kepala ringan, dan lemas','Istirahat cukup, minum hangat, parasetamol bila demam/nyeri','Jaga stamina, cukup tidur, dan makan teratur'),(71,'Keseleo / Terkilir','Ligamen sendi teregang berlebih saat aktivitas fisik','Bengkak, nyeri, dan bercak merah/memar di sendi setelah cedera','Metode RICE (Rest, Ice, Compression, Elevation) dan pereda nyeri','Pemanasan sebelum olahraga dan hati-hati melangkah'),(72,'Kram Otot','Otot kelelahan, kurang elektrolit, atau dehidrasi','Kram/kaku otot tiba-tiba disertai nyeri sesaat','Peregangan perlahan, kompres hangat, dan minum air/elektrolit','Cukupi cairan, kalium/magnesium, dan pemanasan'),(73,'Bell\'s Palsy','Peradangan saraf wajah (sering pasca infeksi virus/dingin)','Wajah miring satu sisi tiba-tiba, mata sulit menutup','Kortikosteroid sesuai dokter, tetes mata, dan fisioterapi','Hindari paparan angin dingin langsung ke wajah'),(74,'Gigi Berlubang (Karies)','Bakteri mulut mengikis email gigi akibat sisa makanan manis','Gigi berlubang nyeri berdenyut, sensitif panas/dingin','Segera ke dokter gigi untuk penambalan atau perawatan saluran akar','Sikat gigi 2x sehari dengan pasta berfluoride'),(75,'Radang Gusi (Gingivitis)','Penumpukan plak dan karang gigi di garis gusi','Gusi bengkak, merah, dan mudah berdarah saat sikat gigi','Scaling di dokter gigi dan obat kumur antiseptik','Sikat gigi teratur dan bersihkan sela gigi (floss)'),(76,'Mata Bintitan (Hordeolum)','Infeksi bakteri pada kelenjar kelopak mata','Benjolan merah nyeri di kelopak mata, mata merah/berair','Kompres hangat 10ÔÇô15 menit 3x sehari dan salep antibiotik','Jangan mengucek mata dengan tangan kotor'),(77,'Ketombe Parah (Dermatitis Seboroik)','Jamur Malassezia dan kulit kepala berminyak','Gatal kulit kepala, kulit bersisik putih, rambut rontok ringan','Sampo antijamur (ketokonazol/zinc pyrithione)','Keramas teratur dan kelola stres'),(78,'Infeksi Jamur Kuku (Onikomikosis)','Jamur tumbuh di bawah kuku yang lembap','Kuku berubah warna kuning, menebal, dan rapuh','Obat/cat kuku antijamur sesuai saran dokter','Jaga kuku tetap pendek, bersih, dan kering'),(79,'ISPA (Infeksi Saluran Napas Atas)','Infeksi virus/bakteri di hidung dan tenggorokan','Batuk, pilek, sakit tenggorokan, demam ringan, hidung tersumbat','Istirahat, cairan hangat, obat simptomatis sesuai gejala','Pakai masker saat sakit dan rajin cuci tangan'),(80,'Sakit Kepala Sinus (Rinosinusitis)','Peradangan saluran hidung & sinus berkepanjangan','Wajah nyeri saat menunduk, hidung tersumbat, sakit kepala, demam','Bilas hidung saline, dekongestan, dan evaluasi dokter','Jaga kebersihan udara rumah dari debu/asap'),(81,'Alergi Debu Rumah','Tungau debu rumah di kasur, karpet, dan bantal','Bersin-bersin pagi hari, hidung tersumbat, mata berair, gatal','Antihistamin dan pembersihan rutin kamar tidur','Jemur kasur rutin dan gunakan sprei bersih');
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

-- Dump completed on 2026-12-26 15:47:49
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
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=1006 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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

-- Dump completed on 2026-12-26 15:47:49
