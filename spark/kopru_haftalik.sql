-- Adım 1. Her köprünün aynı saatteki geçen hafta verisiyle karşılaştırılması

CREATE OR REPLACE TABLE lake.gold.kopru_haftalik
USING iceberg
AS
SELECT
    bugun.kopru,
    bugun.tarih,
    bugun.saat,
    bugun.ort_arac,
    once.ort_arac AS gecen_hafta,
    round(bugun.ort_arac - once.ort_arac, 1) AS fark
FROM lake.gold.kopru_saatlik bugun
INNER JOIN lake.gold.kopru_saatlik once
    ON bugun.kopru = once.kopru
   AND bugun.saat = once.saat
   AND once.tarih = date_sub(bugun.tarih, 7);

-- Adım 2. Saat 03.00'te haftalık değişimi en yüksek köprü

SELECT
    kopru,
    round(avg(abs(fark)), 1) AS ortalama_mutlak_fark
FROM lake.gold.kopru_haftalik
WHERE saat = 3
GROUP BY kopru
ORDER BY ortalama_mutlak_fark DESC;

-- Performans notu
-- 1. Spark hangi join stratejisini seçti, neden?
-- Cevap: BroadcastHashJoin (BuildRight). EXPLAIN planinda BroadcastHashJoin ve BroadcastExchange gorunuyor. Gold tablosu kucuk oldugu icin Spark sag tarafi broadcast etti.

-- 2. Tablo kaç dosyadan oluşuyor, partition ekler miydiniz?
-- Cevap: 1 dosya, 261 KB. Partition eklemem; tablo kucuk ve partition gereksiz kucuk dosyalar olusturur.

-- 3. Bakım ekibi hangi köprüde geçen haftanın verisine en az güvenebilir?
-- Cevap: Yavuz Sultan Selim Koprusu. Saat 03.00 icin ortalama mutlak haftalik fark 13.1 ile en yuksek.
