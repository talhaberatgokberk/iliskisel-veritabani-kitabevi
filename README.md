# İlişkisel Veritabanı Tasarımı: Online Kitabevi

Bir online kitabevi için ilişkisel veritabanı şeması tasarladım ve **MS SQL Server** ile **MySQL** için ayrı
şema dosyalarını hazırladım. JOIN, alt sorgu, aggregation ve VIEW ile veriyi sorguladım.

> Veriler kurgusaldır (örnek kitap, yazar ve müşteriler); öğrenme ve portfolyo amacıyla hazırlanmıştır.

## ER diyagramı

```mermaid
erDiagram
    kategoriler ||--o{ kitaplar : "icerir"
    kitaplar ||--o{ kitap_yazar : ""
    yazarlar ||--o{ kitap_yazar : ""
    musteriler ||--o{ siparisler : "verir"
    siparisler ||--o{ siparis_kalemleri : "icerir"
    kitaplar ||--o{ siparis_kalemleri : ""
    kategoriler { int kategori_id PK
                  string kategori_adi }
    yazarlar { int yazar_id PK
               string ad_soyad
               string ulke }
    kitaplar { int kitap_id PK
               string baslik
               int kategori_id FK
               decimal fiyat
               int stok
               int yayin_yili }
    kitap_yazar { int kitap_id PK
                  int yazar_id PK }
    musteriler { int musteri_id PK
                 string ad_soyad
                 string eposta
                 string sehir }
    siparisler { int siparis_id PK
                 int musteri_id FK
                 date siparis_tarihi
                 string durum }
    siparis_kalemleri { int siparis_id PK
                        int kitap_id PK
                        int adet
                        decimal birim_fiyat }
```

## Tasarım kararları

- **Normalizasyon (3NF):** Kategori ve yazar bilgisi kitap tablosunda tekrar edilmez, ayrı tablolardadır.
- **Çoka çok ilişki:** Bir kitabın birden fazla yazarı olabilir, bir yazar birden fazla kitap yazabilir. Bu yüzden `kitap_yazar` ara tablosu var, birincil anahtarı (kitap_id, yazar_id) bileşik anahtardır.
- **Sipariş + sipariş kalemleri:** Bir siparişte birden fazla kitap olabilir. Kalemlerde `birim_fiyat` ayrıca tutulur, çünkü kitabın fiyatı sonradan değişse bile eski siparişin tutarı değişmemelidir.
- **Bütünlük kısıtları:** `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` (e-posta), `CHECK` (fiyat > 0, stok >= 0, adet > 0), `DEFAULT`.
- **İndeksler:** Sık JOIN yapılan yabancı anahtar kolonlarına indeks eklendi.

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `sqlserver/01_sema.sql` | T-SQL şema (`IDENTITY`, `NVARCHAR`) |
| `mysql/01_sema.sql` | MySQL şema (`AUTO_INCREMENT`, `utf8mb4`) |
| `ortak/02_ornek_veri.sql` | Her iki sistemde çalışan örnek veri |
| `ortak/03_sorgular.sql` | 9 sorgu: JOIN, aggregation, HAVING, alt sorgu, LEFT JOIN, VIEW |

## Çalıştırma

- **SQL Server (SSMS):** `sqlserver/01_sema.sql` → `ortak/02_ornek_veri.sql` → `ortak/03_sorgular.sql`
- **MySQL (phpMyAdmin / WampServer):** `mysql/01_sema.sql` → `ortak/02_ornek_veri.sql` → `ortak/03_sorgular.sql`

## SQL Server ve MySQL arasındaki farklar (bu projede karşılaştığım)

| Konu | SQL Server | MySQL |
|---|---|---|
| Otomatik artan anahtar | `IDENTITY(1,1)` | `AUTO_INCREMENT` |
| Unicode metin | `NVARCHAR` | `VARCHAR` + `utf8mb4` |
| Satır sınırlama | `SELECT TOP 5` | `LIMIT 5` |
| Toplu çalıştırma ayracı | `GO` | yok |
