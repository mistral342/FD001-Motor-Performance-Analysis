
USE MotorAnaliz;
GO

-- 1. VERI KONTROLU

SELECT COUNT(*) AS ToplamKayit
FROM TrainData;

SELECT TOP 10 *
FROM TrainData
ORDER BY unit_number, time_cycle;


-- 2. MOTOR ANALIZI

SELECT COUNT(DISTINCT unit_number) AS MotorSayisi
FROM TrainData;

SELECT
    unit_number,
    COUNT(*) AS KayitSayisi,
    MAX(time_cycle) AS SonDongu
FROM TrainData
GROUP BY unit_number
ORDER BY unit_number;


-- 3. CALISMA DONGUSU ANALIZI

SELECT
    MIN(time_cycle) AS EnAzDongu,
    MAX(time_cycle) AS EnFazlaDongu,
    AVG(CAST(time_cycle AS FLOAT)) AS OrtalamaDongu
FROM TrainData;


-- 4. SENSOR ISTATISTIKLERI

SELECT
    AVG(sensor_2) AS Sensor2_Ortalama,
    AVG(sensor_3) AS Sensor3_Ortalama,
    AVG(sensor_4) AS Sensor4_Ortalama,
    AVG(sensor_7) AS Sensor7_Ortalama,
    AVG(sensor_9) AS Sensor9_Ortalama,
    AVG(sensor_11) AS Sensor11_Ortalama,
    AVG(sensor_14) AS Sensor14_Ortalama,
    AVG(sensor_15) AS Sensor15_Ortalama,
    AVG(sensor_20) AS Sensor20_Ortalama,
    AVG(sensor_21) AS Sensor21_Ortalama
FROM TrainData;


-- 5. DONGUYE GORE SENSOR ANALIZI

SELECT
    time_cycle,
    AVG(sensor_2) AS Sensor2_Ortalama,
    AVG(sensor_3) AS Sensor3_Ortalama,
    AVG(sensor_4) AS Sensor4_Ortalama,
    AVG(sensor_7) AS Sensor7_Ortalama
FROM TrainData
GROUP BY time_cycle
ORDER BY time_cycle;


-- 6. RUL ISTATISTIKLERI

SELECT
    MIN(RUL) AS EnDusukRUL,
    MAX(RUL) AS EnYuksekRUL,
    AVG(CAST(RUL AS FLOAT)) AS OrtalamaRUL
FROM TrainData;


-- 7. RUL GRUPLARININ KAYIT SAYISI

SELECT
    CASE
        WHEN RUL <= 30 THEN 'Dusuk'
        WHEN RUL <= 100 THEN 'Orta'
        ELSE 'Yuksek'
    END AS RUL_Grubu,
    COUNT(*) AS KayitSayisi
FROM TrainData
GROUP BY
    CASE
        WHEN RUL <= 30 THEN 'Dusuk'
        WHEN RUL <= 100 THEN 'Orta'
        ELSE 'Yuksek'
    END;


-- 8. RUL GRUPLARINA GORE SENSOR ANALIZI

SELECT
    CASE
        WHEN RUL <= 30 THEN 'Dusuk'
        WHEN RUL <= 100 THEN 'Orta'
        ELSE 'Yuksek'
    END AS RUL_Grubu,

    AVG(sensor_2) AS Sensor2_Ortalama,
    STDEV(sensor_2) AS Sensor2_StdSapma,

    AVG(sensor_3) AS Sensor3_Ortalama,
    STDEV(sensor_3) AS Sensor3_StdSapma,

    AVG(sensor_4) AS Sensor4_Ortalama,
    STDEV(sensor_4) AS Sensor4_StdSapma,

    AVG(sensor_7) AS Sensor7_Ortalama,
    STDEV(sensor_7) AS Sensor7_StdSapma,

    AVG(sensor_14) AS Sensor14_Ortalama,
    STDEV(sensor_14) AS Sensor14_StdSapma,

    AVG(sensor_21) AS Sensor21_Ortalama,
    STDEV(sensor_21) AS Sensor21_StdSapma

FROM TrainData
GROUP BY
    CASE
        WHEN RUL <= 30 THEN 'Dusuk'
        WHEN RUL <= 100 THEN 'Orta'
        ELSE 'Yuksek'
    END;


-- 9. TEK MOTORUN SENSOR DEGISIMI

SELECT
    unit_number,
    time_cycle,
    RUL,
    sensor_2,
    sensor_3,
    sensor_4,
    sensor_7,
    sensor_14,
    sensor_21
FROM TrainData
WHERE unit_number = 1
ORDER BY time_cycle;


-- 10. MOTOR 1 SENSOR 4 ISTATISTIKLERI

SELECT
    MIN(sensor_4) AS EnDusukSensor4,
    MAX(sensor_4) AS EnYuksekSensor4,
    AVG(sensor_4) AS OrtalamaSensor4
FROM TrainData
WHERE unit_number = 1;
