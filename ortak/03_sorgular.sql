-- Sorgular: MySQL ve SQL Server'da calisir (fark olan yerler yorumla belirtildi)

-- 1) JOIN: kitap, kategori ve yazar(lar)
SELECT k.baslik, c.kategori_adi, y.ad_soyad AS yazar, k.fiyat
FROM kitaplar k
JOIN kategoriler c  ON c.kategori_id = k.kategori_id
JOIN kitap_yazar ky ON ky.kitap_id   = k.kitap_id
JOIN yazarlar y     ON y.yazar_id    = ky.yazar_id
ORDER BY c.kategori_adi, k.baslik;

-- 2) Aggregation: kategori bazinda ciro (iptal edilen siparisler haric)
SELECT c.kategori_adi, SUM(sk.adet * sk.birim_fiyat) AS ciro, SUM(sk.adet) AS satilan_adet
FROM siparis_kalemleri sk
JOIN siparisler s   ON s.siparis_id  = sk.siparis_id
JOIN kitaplar k     ON k.kitap_id    = sk.kitap_id
JOIN kategoriler c  ON c.kategori_id = k.kategori_id
WHERE s.durum <> 'Iptal'
GROUP BY c.kategori_adi
ORDER BY ciro DESC;

-- 3) GROUP BY + HAVING: toplam harcamasi 400 TL'yi gecen musteriler
SELECT m.ad_soyad, COUNT(DISTINCT s.siparis_id) AS siparis_sayisi,
       SUM(sk.adet * sk.birim_fiyat) AS toplam_harcama
FROM musteriler m
JOIN siparisler s          ON s.musteri_id = m.musteri_id
JOIN siparis_kalemleri sk  ON sk.siparis_id = s.siparis_id
WHERE s.durum <> 'Iptal'
GROUP BY m.ad_soyad
HAVING SUM(sk.adet * sk.birim_fiyat) > 400
ORDER BY toplam_harcama DESC;

-- 4) Alt sorgu: ortalama fiyatin ustundeki kitaplar
SELECT baslik, fiyat
FROM kitaplar
WHERE fiyat > (SELECT AVG(fiyat) FROM kitaplar)
ORDER BY fiyat DESC;

-- 5) Alt sorgu (NOT EXISTS): hic siparis vermemis musteriler
SELECT ad_soyad, sehir
FROM musteriler m
WHERE NOT EXISTS (SELECT 1 FROM siparisler s WHERE s.musteri_id = m.musteri_id);

-- 6) Hic satilmamis kitaplar (LEFT JOIN + IS NULL)
SELECT k.baslik
FROM kitaplar k
LEFT JOIN siparis_kalemleri sk ON sk.kitap_id = k.kitap_id
WHERE sk.kitap_id IS NULL;

-- 7) Stogu 10'un altina dusen kitaplar (yeniden siparis listesi)
SELECT baslik, stok FROM kitaplar WHERE stok < 10 ORDER BY stok;

-- 8) Aylik siparis sayisi
SELECT YEAR(siparis_tarihi) AS yil, MONTH(siparis_tarihi) AS ay, COUNT(*) AS siparis_sayisi
FROM siparisler
GROUP BY YEAR(siparis_tarihi), MONTH(siparis_tarihi)
ORDER BY yil, ay;

-- 9) VIEW: siparis ozeti
CREATE VIEW vw_siparis_ozeti AS
SELECT s.siparis_id, m.ad_soyad AS musteri, s.siparis_tarihi, s.durum,
       SUM(sk.adet * sk.birim_fiyat) AS tutar
FROM siparisler s
JOIN musteriler m         ON m.musteri_id = s.musteri_id
JOIN siparis_kalemleri sk ON sk.siparis_id = s.siparis_id
GROUP BY s.siparis_id, m.ad_soyad, s.siparis_tarihi, s.durum;

SELECT * FROM vw_siparis_ozeti ORDER BY tutar DESC;
