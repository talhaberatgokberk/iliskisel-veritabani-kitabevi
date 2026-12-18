-- Online Kitabevi veritabani - MySQL surumu
CREATE DATABASE IF NOT EXISTS kitabevi CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE kitabevi;

CREATE TABLE kategoriler (
    kategori_id   INT AUTO_INCREMENT PRIMARY KEY,
    kategori_adi  VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE yazarlar (
    yazar_id   INT AUTO_INCREMENT PRIMARY KEY,
    ad_soyad   VARCHAR(100) NOT NULL,
    ulke       VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE kitaplar (
    kitap_id     INT AUTO_INCREMENT PRIMARY KEY,
    baslik       VARCHAR(150) NOT NULL,
    kategori_id  INT NOT NULL,
    fiyat        DECIMAL(8,2) NOT NULL CHECK (fiyat > 0),
    stok         INT NOT NULL DEFAULT 0 CHECK (stok >= 0),
    yayin_yili   INT,
    FOREIGN KEY (kategori_id) REFERENCES kategoriler(kategori_id)
) ENGINE=InnoDB;

-- Kitap - Yazar: cok'a cok iliski icin ara tablo
CREATE TABLE kitap_yazar (
    kitap_id  INT NOT NULL,
    yazar_id  INT NOT NULL,
    PRIMARY KEY (kitap_id, yazar_id),
    FOREIGN KEY (kitap_id) REFERENCES kitaplar(kitap_id),
    FOREIGN KEY (yazar_id) REFERENCES yazarlar(yazar_id)
) ENGINE=InnoDB;

CREATE TABLE musteriler (
    musteri_id  INT AUTO_INCREMENT PRIMARY KEY,
    ad_soyad    VARCHAR(100) NOT NULL,
    eposta      VARCHAR(120) NOT NULL UNIQUE,
    sehir       VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE siparisler (
    siparis_id      INT AUTO_INCREMENT PRIMARY KEY,
    musteri_id      INT NOT NULL,
    siparis_tarihi  DATE NOT NULL,
    durum           VARCHAR(20) NOT NULL DEFAULT 'Hazirlaniyor',
    FOREIGN KEY (musteri_id) REFERENCES musteriler(musteri_id)
) ENGINE=InnoDB;

CREATE TABLE siparis_kalemleri (
    siparis_id    INT NOT NULL,
    kitap_id      INT NOT NULL,
    adet          INT NOT NULL CHECK (adet > 0),
    birim_fiyat   DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (siparis_id, kitap_id),
    FOREIGN KEY (siparis_id) REFERENCES siparisler(siparis_id),
    FOREIGN KEY (kitap_id)   REFERENCES kitaplar(kitap_id)
) ENGINE=InnoDB;

CREATE INDEX idx_siparis_musteri ON siparisler(musteri_id);
CREATE INDEX idx_kitap_kategori  ON kitaplar(kategori_id);
