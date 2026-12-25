# Havacılık Sensör Verileriyle Motor Performansı ve Veri Analizi

## Proje Hakkında

Bu proje, NASA C-MAPSS FD001 veri seti kullanılarak turbofan motorlarına ait çalışma verilerinin analiz edilmesini amaçlamaktadır.

Çalışmada motorların çalışma döngüleri, sensör ölçümleri ve kalan faydalı ömürleri (Remaining Useful Life - RUL) incelenmiştir. Projenin temel amacı, veri analizi yöntemleri kullanarak motor performansını anlamak ve sensör değerleri ile kalan çalışma ömrü arasındaki ilişkiyi değerlendirmektir.

## Kullanılan Teknolojiler

- Python
- Pandas
- Matplotlib
- SQL Server
- SQL
- PyODBC

> **Not:** SQL sorguları yerel SQL Server ortamındaki `MotorAnaliz` veritabanı (`TrainData` ve `TestData` tabloları) üzerinde çalıştırılmıştır.

## Veri Seti

Projede NASA C-MAPSS FD001 veri seti kullanılmıştır. Veri seti, turbofan motorlarının simüle edilmiş çalışma ve bozulma süreçlerine ait sensör ölçümlerini içermektedir.

Veriler üç dosyadan oluşmaktadır:

- `train_FD001.txt`: Eğitim verileri
- `test_FD001.txt`: Test verileri
- `RUL_FD001.txt`: Test motorlarının kalan faydalı ömür bilgileri

Eğitim verisinde 100 motor ve 20.631 kayıt bulunmaktadır.

> Ham veri dosyaları (`data/` klasörü) ve yerel veritabanı aktarım scriptleri bu depoya eklenmemiştir.

## Yapılan Çalışmalar

### 1. Veri Ön İşleme ve Kontrol

- Veri setlerinin Python ile okunması
- Veri boyutlarının incelenmesi
- Eksik ve tekrarlanan kayıtların kontrol edilmesi
- Motor sayılarının belirlenmesi
- Sabit değerli sensörlerin tespit edilmesi

### 2. Kalan Faydalı Ömür (RUL) Hesaplama

Eğitim verisindeki her motor için maksimum çalışma döngüsü belirlenmiştir. RUL değeri, motorun son çalışma döngüsünden mevcut çalışma döngüsünün çıkarılmasıyla hesaplanmıştır.

### 3. Sensör Analizi ve Görselleştirme

Motorların sensör ölçümleri incelenmiş ve özellikle Sensor 4 ile RUL arasındaki ilişki değerlendirilmiştir. `main.py` kapsamında iki temel grafik oluşturulmuştur:

- Motorların kalan faydalı ömür (RUL) dağılımı
- Motor 1'in çalışma döngülerine göre Sensor 4 değişimi

### 4. SQL Server Analizleri

Veriler SQL Server'a aktarılmış ve `analiz_sorgu.sql` dosyasındaki sorgularla incelenmiştir:

- Toplam kayıt ve motor sayılarının kontrolü
- Çalışma döngüsü özet istatistikleri
- Sensör ortalamaları ve standart sapmaları
- RUL gruplarına göre sensör dağılımları
- Tek motor (Motor 1) ve test verisi özet analizleri

## Proje Klasör Yapısı

```text
FD001-Motor-Performance-Analysis/
│
├── main.py
├── analiz_sorgu.sql
└── README.md
