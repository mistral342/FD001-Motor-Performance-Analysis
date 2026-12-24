
import pandas as pd
import matplotlib.pyplot as plt

from pathlib import Path

# Proje klasörünün konumu
BASE_DIR = Path(__file__).resolve().parent.parent

# Veri dosyalarını okuma
train = pd.read_csv(BASE_DIR / "data" / "train_FD001.txt", sep=r"\s+", header=None)
test = pd.read_csv(BASE_DIR / "data" / "test_FD001.txt", sep=r"\s+", header=None)
rul = pd.read_csv(BASE_DIR / "data" / "RUL_FD001.txt", sep=r"\s+", header=None)

columns = [
    "unit_number", "time_cycle",
    "setting_1", "setting_2", "setting_3"
]

columns += [f"sensor_{i}" for i in range(1, 22)]

train.columns = columns
test.columns = columns


# 2. VERİYİ TANIMA VE KONTROL

print("Eğitim verisi:", train.shape)
print("Test verisi:", test.shape)
print("RUL verisi:", rul.shape)

print("\nİlk 5 kayıt:")
print(train.head())

print("\nEksik değer sayısı:", train.isnull().sum().sum())
print("Tekrarlanan kayıt sayısı:", train.duplicated().sum())
print("Motor sayısı:", train["unit_number"].nunique())

print("\nMotorların çalışma döngüsü bilgileri:")
print(train.groupby("unit_number")["time_cycle"].max().describe().round(2))


# 3. SENSÖR KONTROLÜ

sensor_columns = [f"sensor_{i}" for i in range(1, 22)]

constant_sensors = [
    sensor for sensor in sensor_columns
    if train[sensor].nunique() == 1
]

print("\nSabit kalan sensörler:")
print(constant_sensors)

print("\nSensor 4 istatistikleri:")
print(train["sensor_4"].describe().round(2))


# 4. RUL HESAPLAMA

max_cycles = train.groupby("unit_number")["time_cycle"].max()

train["RUL"] = (
    train["unit_number"].map(max_cycles) - train["time_cycle"]
)

print("\nRUL istatistikleri:")
print(train["RUL"].describe().round(2))


# 5. GRAFİK 1: RUL DAĞILIMI

plt.figure(figsize=(8, 5))

plt.hist(train["RUL"], bins=30, edgecolor="black")

plt.title("Motorların Kalan Çalışma Ömrü Dağılımı")
plt.xlabel("Kalan Çalışma Ömrü (RUL)")
plt.ylabel("Kayıt Sayısı")
plt.grid(axis="y")

plt.show()


# 6. GRAFİK 2: MOTOR 1 SENSOR 4 DEĞİŞİMİ

engine_1 = train[train["unit_number"] == 1]

plt.figure(figsize=(8, 5))

plt.plot(engine_1["time_cycle"], engine_1["sensor_4"])

plt.title("Motor 1 - Sensor 4 Değişimi")
plt.xlabel("Çalışma Döngüsü")
plt.ylabel("Sensor 4 Değeri")
plt.grid()

plt.show()


# 7. GRAFİK 3: SENSOR 4 VE RUL İLİŞKİSİ

plt.figure(figsize=(8, 5))

plt.scatter(
    train["RUL"],
    train["sensor_4"],
    alpha=0.3
)

plt.title("Sensor 4 ve RUL İlişkisi")
plt.xlabel("Kalan Çalışma Ömrü (RUL)")
plt.ylabel("Sensor 4 Değeri")
plt.grid()

plt.show()


# 8. KORELASYON

correlation = train["sensor_4"].corr(train["RUL"])

print("\nSensor 4 ile RUL arasındaki korelasyon:")
print(round(correlation, 3))

   