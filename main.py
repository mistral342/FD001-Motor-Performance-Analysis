from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

base = Path(__file__).resolve().parent.parent
veri = base / "data"

kolonlar = ["motor", "dongu", "s1", "s2", "s3"] + [f"sens_{i}" for i in range(1, 22)]
train = pd.read_csv(veri / "train_FD001.txt", sep=r"\s+", header=None, names=kolonlar)
test = pd.read_csv(veri / "test_FD001.txt", sep=r"\s+", header=None, names=kolonlar)

print(train.shape, test.shape)
print("bos:", train.isna().sum().sum(), "tekrar:", train.duplicated().sum())
print("motor:", train["motor"].nunique())

son_dongu = train.groupby("motor")["dongu"].max()
sabit = [c for c in kolonlar[5:] if train[c].nunique() == 1]
print("sabit:", sabit)

train["rul"] = train["motor"].map(son_dongu) - train["dongu"]
print("corr sens_4:", round(train["sens_4"].corr(train["rul"]), 3))

plt.hist(train["rul"], bins=30)
plt.title("RUL")
plt.show()

m1 = train[train["motor"] == 1]
plt.plot(m1["dongu"], m1["sens_4"])
plt.title("Motor 1 sens_4")
plt.show()
   
