# Oto Sigorta Şirketi Veritabanı (OtoSigortaDB)

Bu proje, **Veri Tabanı Yönetim Sistemleri** dersi kapsamında oto sigorta ve kasko acentelerinin müşteri, araç, poliçe ve hasar süreçlerini ilişkisel bütünlük içinde yönetebilmesi amacıyla **MySQL 8.0** kullanılarak geliştirilmiştir.

## Veritabanı Mimarisi ve Tablolar

Sistem, **Üçüncü Normal Form (3NF)** kurallarına uygun olarak tasarlanmış **6 temel tablodan** oluşmaktadır:

1. **`Musteriler`**: Sigortalı araç sahiplerinin kimlik (`Tc_No` UNIQUE), iletişim ve şehir bilgileri.
2. **`Calisanlar`**: Sigorta danışmanları, müşteri temsilcileri ve hasar eksperlerinin görev ve maaş bilgileri.
3. **`KaskoPaketleri`**: Zorunlu Trafik, Dar Kasko, Genişletilmiş Kasko ve Tam Kasko ürünlerinin fiyat ve teminat detayları.
4. **`Araclar`**: Müşterilere kayıtlı araçların plaka (`UNIQUE`), marka, model ve rayiç bedel kayıtları (`Musteri_ID` FK).
5. **`Policeler`**: Araç, çalışan ve kasko paketini birleştiren merkez köprü tablosu (`Arac_ID`, `Calisan_ID`, `Paket_ID` FK).
6. **`Hasarlar`**: Aktif poliçeler kapsamında açılan kaza, cam ve doğal afet hasar kayıtları (`Police_ID` FK).

## EER Diyagramı Şeması
<img width="4835" height="3185" alt="OtoSigortaDB ER Diyagramı" src="https://github.com/user-attachments/assets/538db965-22f7-46ae-85ea-d1b7cc2db54f" />

## EER Diyagramı Tabloları
<img width="620" height="862" alt="OtoSigortaDB ER Diyagramı Tabloları" src="https://github.com/user-attachments/assets/f8f40c75-6480-4710-ac11-a07c0ca2542f" />

## Kullanılan Teknolojiler ve Özellikler

- **VTYS:** MySQL Server 8.0 
- **Modelleme:** MySQL Workbench (Reverse Engineer EER)
- **Veri Bütünlüğü:** `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DECIMAL(10,2)` 
- **Raporlama Sorguları:** `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING` ve `ORDER BY`
