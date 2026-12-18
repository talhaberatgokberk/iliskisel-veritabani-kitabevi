-- Ornek (kurgusal) veri. IDENTITY/AUTO_INCREMENT sirayla 1'den baslar.
INSERT INTO kategoriler (kategori_adi) VALUES
 ('Roman'), ('Bilim'), ('Tarih'), ('Bilgisayar'), ('Cocuk');

INSERT INTO yazarlar (ad_soyad, ulke) VALUES
 ('Selin Aras','Turkiye'), ('Mert Kaya','Turkiye'), ('Elena Rossi','Italya'),
 ('John Carter','ABD'), ('Aylin Demir','Turkiye'), ('Hans Weber','Almanya'),
 ('Zeynep Acar','Turkiye'), ('Omar Haddad','Misir');

INSERT INTO kitaplar (baslik, kategori_id, fiyat, stok, yayin_yili) VALUES
 ('Sessiz Liman',1,145.00,30,2021),
 ('Yildizlarin Dili',2,210.00,12,2020),
 ('Anadolu Yollari',3,185.50,8,2019),
 ('Veriyle Dusunmek',4,260.00,25,2023),
 ('Pythonla Ilk Adim',4,230.00,40,2024),
 ('Kucuk Kasifin Gunlugu',5,95.00,60,2022),
 ('Gece Treni',1,130.00,5,2018),
 ('Evrenin Sirlari',2,240.00,15,2022),
 ('Eski Sehirler',3,175.00,20,2017),
 ('SQL Atolyesi',4,275.00,18,2025),
 ('Orman Masali',5,85.00,3,2021),
 ('Kayip Mektuplar',1,120.00,22,2016);

INSERT INTO kitap_yazar (kitap_id, yazar_id) VALUES
 (1,1),(2,3),(3,2),(4,4),(4,6),(5,2),(6,5),(7,1),(8,3),(9,8),(10,6),(10,2),(11,5),(12,7);

INSERT INTO musteriler (ad_soyad, eposta, sehir) VALUES
 ('Ali Yilmaz','ali@ornek.com','Bursa'),
 ('Ayse Kara','ayse@ornek.com','Sinop'),
 ('Can Ozturk','can@ornek.com','Istanbul'),
 ('Deniz Aksoy','deniz@ornek.com','Ankara'),
 ('Ece Polat','ece@ornek.com','Bursa'),
 ('Fatih Celik','fatih@ornek.com','Izmir'),
 ('Gizem Tas','gizem@ornek.com','Sinop');

INSERT INTO siparisler (musteri_id, siparis_tarihi, durum) VALUES
 (1,'2026-01-10','Teslim Edildi'),
 (2,'2026-01-22','Teslim Edildi'),
 (1,'2026-02-03','Teslim Edildi'),
 (3,'2026-02-14','Teslim Edildi'),
 (4,'2026-03-05','Teslim Edildi'),
 (5,'2026-03-18','Iptal'),
 (2,'2026-04-02','Teslim Edildi'),
 (3,'2026-04-20','Kargoda'),
 (6,'2026-05-11','Hazirlaniyor');

INSERT INTO siparis_kalemleri (siparis_id, kitap_id, adet, birim_fiyat) VALUES
 (1,1,1,145.00),(1,5,1,230.00),
 (2,6,3,95.00),
 (3,4,1,260.00),(3,10,1,275.00),
 (4,2,2,210.00),(4,8,1,240.00),
 (5,5,2,230.00),(5,9,1,175.00),
 (6,7,1,130.00),
 (7,10,1,275.00),(7,5,1,230.00),
 (8,3,1,185.50),
 (9,12,2,120.00),(9,4,1,260.00);
