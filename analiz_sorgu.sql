USE MotorAnaliz;
GO

-- veri kontrol
SELECT COUNT(*) AS kayit_sayisi FROM TrainData;
SELECT TOP 10 * FROM TrainData ORDER BY unit_number, time_cycle;

-- motor ve dongu ozeti
SELECT COUNT(DISTINCT unit_number) AS motor_sayisi FROM TrainData;

SELECT unit_number, COUNT(*) AS satir, MAX(time_cycle) AS son_dongu
FROM TrainData
GROUP BY unit_number
ORDER BY unit_number;

SELECT
    MIN(time_cycle) AS min_dongu,
    MAX(time_cycle) AS max_dongu,
    AVG(CAST(time_cycle AS FLOAT)) AS ort_dongu
FROM TrainData;

-- sensor ortalamalari
SELECT
    AVG(sensor_2) AS s2, AVG(sensor_3) AS s3, AVG(sensor_4) AS s4,
    AVG(sensor_7) AS s7, AVG(sensor_9) AS s9, AVG(sensor_11) AS s11,
    AVG(sensor_14) AS s14, AVG(sensor_15) AS s15, AVG(sensor_20) AS s20,
    AVG(sensor_21) AS s21
FROM TrainData;

SELECT
    time_cycle,
    AVG(sensor_2) AS s2, AVG(sensor_3) AS s3,
    AVG(sensor_4) AS s4, AVG(sensor_7) AS s7
FROM TrainData
GROUP BY time_cycle
ORDER BY time_cycle;

-- rul ozeti ve gruplar
SELECT MIN(RUL) AS min_rul, MAX(RUL) AS max_rul, AVG(CAST(RUL AS FLOAT)) AS ort_rul
FROM TrainData;

WITH rul_grp AS (
    SELECT *,
        CASE
            WHEN RUL <= 30 THEN 'Dusuk'
            WHEN RUL <= 100 THEN 'Orta'
            ELSE 'Yuksek'
        END AS grup
    FROM TrainData
)
SELECT grup, COUNT(*) AS kayit FROM rul_grp GROUP BY grup;

WITH rul_grp AS (
    SELECT *,
        CASE
            WHEN RUL <= 30 THEN 'Dusuk'
            WHEN RUL <= 100 THEN 'Orta'
            ELSE 'Yuksek'
        END AS grup
    FROM TrainData
)
SELECT
    grup,
    AVG(sensor_2) AS s2_ort, STDEV(sensor_2) AS s2_std,
    AVG(sensor_3) AS s3_ort, STDEV(sensor_3) AS s3_std,
    AVG(sensor_4) AS s4_ort, STDEV(sensor_4) AS s4_std,
    AVG(sensor_7) AS s7_ort, STDEV(sensor_7) AS s7_std,
    AVG(sensor_14) AS s14_ort, STDEV(sensor_14) AS s14_std,
    AVG(sensor_21) AS s21_ort, STDEV(sensor_21) AS s21_std
FROM rul_grp
GROUP BY grup;

-- motor 1 takibi
SELECT unit_number, time_cycle, RUL, sensor_2, sensor_3, sensor_4, sensor_7, sensor_14, sensor_21
FROM TrainData
WHERE unit_number = 1
ORDER BY time_cycle;

SELECT MIN(sensor_4) AS min_s4, MAX(sensor_4) AS max_s4, AVG(sensor_4) AS ort_s4
FROM TrainData
WHERE unit_number = 1;

-- test tarafi
SELECT COUNT(DISTINCT unit_number) AS test_motor FROM TestData;

SELECT unit_number, MAX(time_cycle) AS son_dongu
FROM TestData
GROUP BY unit_number
ORDER BY unit_number;
