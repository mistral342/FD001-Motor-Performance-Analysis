# Havacılık Sensör Verileriyle Motor Performansı ve Veri Analizi

## Proje Hakkında

Bu proje, NASA C-MAPSS FD001 veri seti kullanılarak turbofan motorlarına ait çalışma verilerinin analiz edilmesini amaçlamaktadır.

Çalışmada motorların çalışma döngüleri, sensör ölçümleri ve kalan faydalı ömürleri (Remaining Useful Life - RUL) incelenmiştir.

Projenin temel amacı, veri analizi yöntemleri kullanarak motor performansını anlamak ve sensör değerleri ile kalan çalışma ömrü arasındaki ilişkiyi değerlendirmektir.

## Kullanılan Teknolojiler

- Python
- Pandas
- Matplotlib
- SQL Server
- SQL
- PyODBC

## Veri Seti

Projede NASA C-MAPSS FD001 veri seti kullanılmıştır.

Veri seti, turbofan motorlarının simüle edilmiş çalışma ve bozulma süreçlerine ait sensör ölçümlerini içermektedir.

Veriler üç dosyadan oluşmaktadır:

- `train_FD001.txt`: Eğitim verileri
- `test_FD001.txt`: Test verileri
- `RUL_FD001.txt`: Test motorlarının kalan faydalı ömür bilgileri

Eğitim verisinde 100 motor ve 20.631 kayıt bulunmaktadır.

## Yapılan Çalışmalar

### 1. Veri Ön İşleme ve Kontrol

- Veri setlerinin Python ile okunması
- Veri boyutlarının incelenmesi
- Eksik ve tekrarlanan kayıtların kontrol edilmesi
- Motor sayılarının belirlenmesi
- Sensör değerlerinin incelenmesi
- Sabit değerli sensörlerin belirlenmesi

### 2. Kalan Faydalı Ömür (RUL) Hesaplama

Eğitim verisindeki her motor için maksimum çalışma döngüsü belirlenmiştir.

RUL değeri, motorun son çalışma döngüsünden mevcut çalışma döngüsünün çıkarılmasıyla hesaplanmıştır.

### 3. Sensör Analizi

Motorların sensör ölçümleri incelenmiş ve özellikle Sensor 4 üzerinde durulmuştur.

Sensor 4 değerlerinin çalışma döngülerine göre değişimi değerlendirilmiştir.

### 4. Veri Görselleştirme

Çalışmada üç temel grafik oluşturulmuştur:

- Motorların kalan faydalı ömür dağılımı
- Bir motorun çalışma döngülerine göre Sensor 4 değişimi
- Sensor 4 ile RUL arasındaki ilişki

### 5. SQL Server Analizleri

Veriler SQL Server'a aktarılmış ve temel SQL sorgularıyla analiz edilmiştir.

Yapılan işlemler:

- Toplam kayıt sayısının belirlenmesi
- Motor sayılarının incelenmesi
- Çalışma döngülerinin analiz edilmesi
- Sensör ortalamalarının hesaplanması
- RUL değerlerinin incelenmesi

## Proje Klasör Yapısı

```text
FD001_Proje/
│
├── data/
│   ├── train_FD001.txt
│   ├── test_FD001.txt
│   └── RUL_FD001.txt
│
├── python/
│   ├── main.py
│   └── aktarim/
│       ├── sql_import.py
│       ├── sql_test.py
│       └── sql_rul.py
│
├── sql/
│   └── analiz_sorgulari.sql
│
└── README.md
```

## Sonuç

Bu proje kapsamında Python ve SQL Server kullanılarak motor sensör verileri incelenmiş, veri kontrolleri gerçekleştirilmiş, kalan faydalı ömür değerleri hesaplanmış ve temel veri görselleştirmeleri oluşturulmuştur.

Çalışma, Python ve SQL kullanarak veri analizi süreçlerini uygulamalı olarak geliştirmek amacıyla hazırlanmıştır.