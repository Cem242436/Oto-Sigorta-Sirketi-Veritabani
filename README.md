# Oto Sigorta Şirketi Veritabanı (OtoKaskoDB)

Bu proje, **Veri Tabanı Yönetim Sistemleri** dersi kapsamında oto sigorta ve kasko acentelerinin müşteri, araç, poliçe ve hasar süreçlerini ilişkisel bütünlük içinde yönetebilmesi amacıyla **MySQL 8.0** kullanılarak geliştirilmiştir.

## Veritabanı Mimarisi ve Tablolar

Sistem, 4 katmanlı hiyerarşide tasarlanmış **6 temel tablodan** oluşmaktadır:

1. **`Musteriler`**: Sigortalı araç sahiplerinin kimlik (`Tc_No` UNIQUE), iletişim ve şehir bilgileri.
2. **`Calisanlar`**: Sigorta danışmanları, müşteri temsilcileri ve hasar eksperlerinin görev ve maaş bilgileri.
3. **`KaskoPaketleri`**: Zorunlu Trafik, Dar Kasko, Genişletilmiş Kasko ve Tam Kasko ürünlerinin fiyat ve teminat detayları.
4. **`Araclar`**: Müşterilere kayıtlı araçların plaka (`UNIQUE`), marka, model ve rayiç bedel kayıtları (`MusteriID` FK).
5. **`Policeler`**: Araç, çalışan ve kasko paketini birleştiren merkez köprü tablosu (`MusteriID`, `AracID`, `CalisanID`, `PaketID` FK).
6. **`Hasarlar`**: Aktif poliçeler kapsamında açılan kaza, cam ve doğal afet hasar kayıtları (`PoliceID` FK).

## EER Diyagramı
<img width="4835" height="3185" alt="OtoSigortaDB ER Diyagramı" src="https://github.com/user-attachments/assets/bbb1b7dc-2a9e-4156-816c-20af6cf9f073" />


## EER Diyagramı Tabloları
<img width="620" height="862" alt="OtoSigortaDB ER Diyagramı Tabloları" src="https://github.com/user-attachments/assets/a456984a-1713-4a3b-9660-4db7afad3b7f" />


## Kullanılan Teknolojiler ve Özellikler

- **VTYS:** MySQL Server 8.0 
- **Modelleme:** MySQL Workbench 
- **Veri Bütünlüğü:** `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DECIMAL(10,2)` 
- **Raporlama Sorguları:** `INNER JOIN`, `LEFT JOIN`, `COUNT()`, `GROUP BY`, `HAVING` ve `ORDER BY`
