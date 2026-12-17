-- 1. Veritabanını oluşturma ve aktif hale getirme
CREATE DATABASE OtoSigortaDB;
USE OtoSigortaDB;

-- 2. Müşteriler Tablosu (Ana Varlık - T.C. Kimlik No tekildir)
CREATE TABLE Musteriler (
    MusteriID INT PRIMARY KEY AUTO_INCREMENT,
    Tc_No VARCHAR(11) NOT NULL UNIQUE,
    Ad VARCHAR(50) NOT NULL,
    Soyad VARCHAR(50) NOT NULL,
    Telefon VARCHAR(15) NOT NULL,
    Sehir VARCHAR(50) NOT NULL
);

-- 3. Çalışanlar Tablosu (Acente personeli ve maaş bilgileri)
CREATE TABLE Calisanlar (
    CalisanID INT PRIMARY KEY AUTO_INCREMENT,
    Ad VARCHAR(50) NOT NULL,
    Soyad VARCHAR(50) NOT NULL,
    Gorevi VARCHAR(50) NOT NULL,
    Telefon VARCHAR(15) NOT NULL,
    Maas DECIMAL(10,2) NOT NULL
);

-- 4. Kasko Paketleri Tablosu (Sunulan sigorta ürün kataloğu)
CREATE TABLE KaskoPaketleri (
    PaketID INT PRIMARY KEY AUTO_INCREMENT,
    PaketAdi VARCHAR(50) NOT NULL,
    Fiyat DECIMAL(10,2) NOT NULL,
    Aciklama VARCHAR(200)
);

-- 5. Araçlar Tablosu (Musteriler tablosuna MusteriID ile bağlıdır)
CREATE TABLE Araclar (
    AracID INT PRIMARY KEY AUTO_INCREMENT,
    MusteriID INT NOT NULL,
    Plaka VARCHAR(20) NOT NULL UNIQUE,
    Marka VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    ModelYili INT NOT NULL,
    AracDegeri DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (MusteriID) REFERENCES Musteriler(MusteriID)
);

-- 6. Poliçeler Tablosu (Müşteri, Araç, Çalışan ve Paketi birleştiren merkez tablo)
CREATE TABLE Policeler (
    PoliceID INT PRIMARY KEY AUTO_INCREMENT,
    MusteriID INT NOT NULL,
    AracID INT NOT NULL,
    CalisanID INT NOT NULL,
    PaketID INT NOT NULL,
    BaslangicTarihi DATE NOT NULL,
    BitisTarihi DATE NOT NULL,
    ToplamUcret DECIMAL(10,2) NOT NULL,
    Durum VARCHAR(20) NOT NULL,
    FOREIGN KEY (MusteriID) REFERENCES Musteriler(MusteriID),
    FOREIGN KEY (AracID) REFERENCES Araclar(AracID),
    FOREIGN KEY (CalisanID) REFERENCES Calisanlar(CalisanID),
    FOREIGN KEY (PaketID) REFERENCES KaskoPaketleri(PaketID)
);

-- 7. Hasarlar Tablosu (Policeler tablosuna PoliceID ile bağlıdır)
CREATE TABLE Hasarlar (
    HasarID INT PRIMARY KEY AUTO_INCREMENT,
    PoliceID INT NOT NULL,
    HasarTarihi DATE NOT NULL,
    HasarTuru VARCHAR(50) NOT NULL,
    Aciklama VARCHAR(200),
    HasarTutari DECIMAL(10,2) NOT NULL,
    Durum VARCHAR(20) NOT NULL,
    FOREIGN KEY (PoliceID) REFERENCES Policeler(PoliceID)
);