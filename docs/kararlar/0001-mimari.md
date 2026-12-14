# 0001 Mimari: batch, streaming ve tablo formatı

Durum: Önerildi
Tarih: 23 Kasım 2026

## Bağlam

<!-- Kararı gerektiren durum: kaynaklar, tüketiciler, gecikme ihtiyaçları ve kısıtlar. 
Toplu ulaşım verileri için iki farklı ihtiyaç bulunmaktadır:

Aylık olarak hat ve ilçe bazında toplam yolcu sayılarının raporlanması.

Duraklardaki geçiş sayılarının en fazla 5 dakika gecikmeyle takip edilmesi ve yoğunluk durumunda uyarı verilmesi.
-->

## Karar

<!-- Seçilen yol, tek cümleyle: batch ve streaming bileşenleri, tablo formatı ve katalog. 
Aylık raporlar için batch, durak yoğunluğunu takip etmek için streaming kullanılacaktır. Veriler Apache Iceberg tablo formatında saklanacak ve Iceberg REST Catalog ile yönetilecektir.
-->


## Gerekçe

<!-- Ölçülebilir ihtiyaçlar ve elenen seçenekler. 
Aylık raporların sürekli güncellenmesine gerek yoktur. Bu nedenle verilerin belirli zamanlarda toplu işlenmesi yeterlidir.

Durak yoğunluğu ise güncel verilerle takip edilmelidir. Bu nedenle veriler geldikçe işlenmelidir.

Iceberg, verilerin güvenilir şekilde yönetilmesini ve geçmiş sürümlerine erişilmesini sağlar. Katalog sayesinde DuckDB ve Spark aynı tabloları bulabilir.

Yalnızca batch kullanılması, 5 dakikalık güncellik ihtiyacını karşılamayacağı için tercih edilmemiştir.
-->

## Sonuçlar

<!-- Kararın getirdiği iş, maliyet ve risk. 
Aylık raporlar belirlenen zamanlarda oluşturulacaktır.

Durak yoğunluğu daha güncel verilerle takip edilebilecektir.

Batch ve streaming süreçlerinin birlikte yönetilmesi gerekecektir.

Streaming için ek sistem kaynakları ve izleme ihtiyacı oluşabilir.
-->
