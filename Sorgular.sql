-- 1. Tüm müşterileri listele (SELECT *)
SELECT * FROM musteriler;

-- 2. Çalışanların sadece ad, soyad ve görev bilgilerini listele
SELECT Ad, Soyad, Gorevi FROM calisanlar;

-- 3. Kasko paketlerini özel sütun başlıklarıyla listele (AS)
SELECT PaketAdi AS Paket_Adi, Fiyat AS Yillik_Fiyat
FROM kaskopaketleri;

-- 4. Müşterilerin bulunduğu şehirleri tekrarsız listele (DISTINCT)
SELECT DISTINCT Sehir FROM musteriler;


-- 2. WHERE, KARŞILAŞTIRMA OPERATÖRLERİ, AND, OR, !=

-- 5. İstanbul'da yaşayan müşterileri getir (=)
SELECT Ad, Soyad, Telefon, Sehir
FROM musteriler
WHERE Sehir = 'İstanbul';

-- 6. Araç değeri 1.000.000 TL'den büyük araçları getir (>)
SELECT Plaka, Marka, Model, AracDegeri
FROM araclar
WHERE AracDegeri > 1000000;

-- 7. Durumu 'İptal' olmayan poliçeleri getir (!=)
SELECT PoliceID, MusteriID, AracID, ToplamUcret, Durum
FROM policeler
WHERE Durum != 'İptal';

-- 8. Model yılı 2020 ve üzeri olup değeri 800.000 TL'den yüksek araçları getir (AND)
SELECT Plaka, Marka, Model, ModelYili, AracDegeri
FROM araclar
WHERE ModelYili >= 2020 AND AracDegeri > 800000;

-- 9. Ankara veya İzmir'deki müşterileri getir (OR)
SELECT MusteriID, Ad, Soyad, Sehir
FROM musteriler
WHERE Sehir = 'Ankara' OR Sehir = 'İzmir';


-- 3. BETWEEN, IN, LIKE, _ VE NOT LIKE

-- 10. Maaşı 30.000 TL ile 50.000 TL arasında olan çalışanları getir (BETWEEN)
SELECT Ad, Soyad, Gorevi, Maas
FROM calisanlar
WHERE Maas BETWEEN 30000 AND 50000;

-- 11. 2026 yılı içinde başlayan poliçeleri getir (BETWEEN - tarih aralığı)
SELECT PoliceID, MusteriID, BaslangicTarihi, BitisTarihi, ToplamUcret
FROM policeler
WHERE BaslangicTarihi BETWEEN '2026-01-01' AND '2026-12-31';

-- 12. Belirli markalara ait araçları getir (IN)
SELECT Plaka, Marka, Model, ModelYili
FROM araclar
WHERE Marka IN ('Toyota', 'Volkswagen', 'Renault', 'Hyundai');

-- 13. Plakası '34' ile başlayan araçları getir (LIKE 'A%')
SELECT AracID, Plaka, Marka, Model
FROM araclar
WHERE Plaka LIKE '34%';

-- 14. Açıklamasında 'cam' geçen hasar kayıtlarını getir (LIKE '%A%')
SELECT HasarID, PoliceID, HasarTuru, Aciklama, HasarTutari
FROM hasarlar
WHERE Aciklama LIKE '%cam%';

-- 15. Soyadı 'oğlu' ile biten müşterileri getir (LIKE '%A')
SELECT Ad, Soyad, Telefon, Sehir
FROM musteriler
WHERE Soyad LIKE '%oğlu';

-- 16. Adının ikinci harfi 'e' olan çalışanları getir (LIKE '_a%')
SELECT CalisanID, Ad, Soyad, Gorevi
FROM calisanlar
WHERE Ad LIKE '_e%';

-- 17. Durumu 'İptal' ile bitmeyen hasar kayıtlarını getir (NOT LIKE)
SELECT HasarID, PoliceID, HasarTuru, Durum
FROM hasarlar
WHERE Durum NOT LIKE '%İptal';


-- 4. MATEMATİKSEL İŞLEM, ORDER BY VE LIMIT

-- 18. Çalışanlara %15 zam yapılırsa oluşacak yeni maaşları hesapla
SELECT Ad, Soyad, Maas, (Maas * 1.15) AS Zamli_Maas
FROM calisanlar;

-- 19. Kasko paketlerini fiyata göre pahalıdan ucuza sırala (ORDER BY DESC)
SELECT PaketAdi, Fiyat, Aciklama
FROM kaskopaketleri
ORDER BY Fiyat DESC;

-- 20. En yüksek değerli ilk 5 aracı listele (ORDER BY DESC + LIMIT)
SELECT Plaka, Marka, Model, AracDegeri
FROM araclar
ORDER BY AracDegeri DESC
LIMIT 5;

-- 21. Bitiş tarihi en yakın ilk 5 aktif poliçeyi listele
SELECT PoliceID, MusteriID, AracID, BitisTarihi, Durum
FROM policeler
WHERE Durum = 'Aktif'
ORDER BY BitisTarihi ASC
LIMIT 5;


-- 5. TOPLAMA FONKSİYONLARI, GROUP BY VE HAVING

-- 22. Toplam poliçe sayısını ve toplam poliçe cirosunu bul (COUNT, SUM)
SELECT COUNT(*) AS Toplam_Police_Sayisi, SUM(ToplamUcret) AS Toplam_Ciro
FROM policeler;

-- 23. Ortalama, en düşük ve en yüksek hasar tutarlarını bul (AVG, MIN, MAX)
SELECT AVG(HasarTutari) AS Ortalama_Hasar, MIN(HasarTutari) AS En_Dusuk_Hasar, MAX(HasarTutari) AS En_Yuksek_Hasar
FROM hasarlar;

-- 24. Şehirlere göre müşteri sayısını çoktan aza listele (GROUP BY)
SELECT Sehir, COUNT(*) AS Musteri_Sayisi
FROM musteriler
GROUP BY Sehir
ORDER BY Musteri_Sayisi DESC;

-- 25. Birden fazla aracı olan müşterileri bul (GROUP BY + HAVING)
SELECT MusteriID, COUNT(AracID) AS Arac_Sayisi
FROM araclar
GROUP BY MusteriID
HAVING COUNT(AracID) > 1;

-- 26. Aktif poliçeler üzerinden toplam geliri 30.000 TL'yi aşan paket ID'lerini listele (WHERE + GROUP BY + HAVING + ORDER BY)
SELECT PaketID, COUNT(*) AS Police_Sayisi, SUM(ToplamUcret) AS Toplam_Paket_Geliri
FROM policeler
WHERE Durum = 'Aktif'
GROUP BY PaketID
HAVING SUM(ToplamUcret) > 30000
ORDER BY Toplam_Paket_Geliri DESC;


-- 6. JOIN SORGULARI (6 TABLO İLİŞKİSİNİN TAMAMI)

-- 27. Tüm müşterileri ve varsa araçlarını listele (musteriler - araclar / LEFT JOIN)
SELECT musteriler.MusteriID, musteriler.Ad, musteriler.Soyad, araclar.Plaka, araclar.Marka, araclar.Model
FROM musteriler
LEFT JOIN araclar ON musteriler.MusteriID = araclar.MusteriID;

-- 28. Poliçesi olan müşterilerin poliçe tarih ve ücret bilgilerini getir (musteriler - policeler / INNER JOIN)
SELECT musteriler.Ad, musteriler.Soyad, policeler.PoliceID, policeler.BaslangicTarihi, policeler.BitisTarihi, policeler.ToplamUcret
FROM policeler
INNER JOIN musteriler ON policeler.MusteriID = musteriler.MusteriID;

-- 29. Sigortalanan araçların plaka, marka ve poliçe durumlarını getir (araclar - policeler / INNER JOIN)
SELECT araclar.Plaka, araclar.Marka, araclar.Model, policeler.PoliceID, policeler.Durum, policeler.ToplamUcret
FROM policeler
INNER JOIN araclar ON policeler.AracID = araclar.AracID;

-- 30. Tüm çalışanları ve düzenledikleri poliçeleri getir; poliçe kesmeyenler de görünsün (calisanlar - policeler / RIGHT JOIN)
SELECT policeler.PoliceID, policeler.ToplamUcret, calisanlar.Ad, calisanlar.Soyad, calisanlar.Gorevi
FROM policeler
RIGHT JOIN calisanlar ON policeler.CalisanID = calisanlar.CalisanID;

-- 31. Kasko paketlerine göre satış adedini ve toplam geliri hesapla (kaskopaketleri - policeler / INNER JOIN + GROUP BY)
SELECT kaskopaketleri.PaketAdi, COUNT(policeler.PoliceID) AS Satis_Sayisi, SUM(policeler.ToplamUcret) AS Toplam_Gelir
FROM policeler
INNER JOIN kaskopaketleri ON policeler.PaketID = kaskopaketleri.PaketID
GROUP BY kaskopaketleri.PaketAdi
ORDER BY Toplam_Gelir DESC;

-- 32. Tutarı 25.000 TL'den düşük hasar kayıtlarını poliçe bilgileriyle getir (policeler - hasarlar / INNER JOIN + WHERE <)
SELECT policeler.PoliceID, policeler.Durum, hasarlar.HasarTarihi, hasarlar.HasarTuru, hasarlar.HasarTutari
FROM policeler
INNER JOIN hasarlar ON policeler.PoliceID = hasarlar.PoliceID
WHERE hasarlar.HasarTutari < 25000
ORDER BY hasarlar.HasarTutari ASC;