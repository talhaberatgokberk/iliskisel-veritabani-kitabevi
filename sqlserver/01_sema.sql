-- Online Kitabevi veritabani - MS SQL Server (T-SQL) surumu
CREATE DATABASE kitabevi;
GO
USE kitabevi;
GO

CREATE TABLE kategoriler (
    kategori_id   INT IDENTITY(1,1) PRIMARY KEY,
    kategori_adi  NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE yazarlar (
    yazar_id   INT IDENTITY(1,1) PRIMARY KEY,
    ad_soyad   NVARCHAR(100) NOT NULL,
    ulke       NVARCHAR(50)
);

CREATE TABLE kitaplar (
    kitap_id     INT IDENTITY(1,1) PRIMARY KEY,
    baslik       NVARCHAR(150) NOT NULL,
    kategori_id  INT NOT NULL REFERENCES kategoriler(kategori_id),
    fiyat        DECIMAL(8,2) NOT NULL CHECK (fiyat > 0),
    stok         INT NOT NULL DEFAULT 0 CHECK (stok >= 0),
    yayin_yili   INT
);

CREATE TABLE kitap_yazar (
    kitap_id  INT NOT NULL REFERENCES kitaplar(kitap_id),
    yazar_id  INT NOT NULL REFERENCES yazarlar(yazar_id),
    PRIMARY KEY (kitap_id, yazar_id)
);

CREATE TABLE musteriler (
    musteri_id  INT IDENTITY(1,1) PRIMARY KEY,
    ad_soyad    NVARCHAR(100) NOT NULL,
    eposta      NVARCHAR(120) NOT NULL UNIQUE,
    sehir       NVARCHAR(50)
);

CREATE TABLE siparisler (
    siparis_id      INT IDENTITY(1,1) PRIMARY KEY,
    musteri_id      INT NOT NULL REFERENCES musteriler(musteri_id),
    siparis_tarihi  DATE NOT NULL,
    durum           NVARCHAR(20) NOT NULL DEFAULT 'Hazirlaniyor'
);

CREATE TABLE siparis_kalemleri (
    siparis_id    INT NOT NULL REFERENCES siparisler(siparis_id),
    kitap_id      INT NOT NULL REFERENCES kitaplar(kitap_id),
    adet          INT NOT NULL CHECK (adet > 0),
    birim_fiyat   DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (siparis_id, kitap_id)
);

CREATE INDEX idx_siparis_musteri ON siparisler(musteri_id);
CREATE INDEX idx_kitap_kategori  ON kitaplar(kategori_id);
GO
