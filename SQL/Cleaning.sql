-- ===== PART A: cleaning (run file 01 first, cardiac_raw must have 52200 rows) =====
USE cardiac_db;
SET SQL_SAFE_UPDATES = 0;

-- Working copy: the raw table is never touched
DROP TABLE IF EXISTS cardiac_clean;
CREATE TABLE cardiac_clean LIKE cardiac_raw;
INSERT INTO cardiac_clean SELECT * FROM cardiac_raw;
ALTER TABLE cardiac_clean
    ADD COLUMN admission_dt DATE, ADD COLUMN discharge_dt DATE,
    ADD COLUMN age_n DECIMAL(14,3), ADD COLUMN bmi_n DECIMAL(14,3), ADD COLUMN chol_n DECIMAL(14,3),
    ADD COLUMN hr_n DECIMAL(14,3), ADD COLUMN sbp_n DECIMAL(14,3), ADD COLUMN dbp_n DECIMAL(14,3),
    ADD COLUMN sugar_n DECIMAL(14,3), ADD COLUMN ckmb_n DECIMAL(14,3), ADD COLUMN trop_n DECIMAL(14,4),
    ADD COLUMN los_n DECIMAL(14,3), ADD COLUMN cost_n DECIMAL(14,3),
    ADD COLUMN trop_flag VARCHAR(40), ADD COLUMN dis_rebuilt TINYINT NOT NULL DEFAULT 0,
    ADD COLUMN any_imputed TINYINT NOT NULL DEFAULT 0,
    ADD INDEX ix_pid (Patient_ID);

-- STEP 1: duplicates - keep the first row of every Patient_ID (removes 1,000 exact copies + 200 near copies)
UPDATE cardiac_clean SET Patient_ID = UPPER(TRIM(Patient_ID));
DELETE c FROM cardiac_clean c
JOIN (SELECT Patient_ID, MIN(raw_id) AS keep_id FROM cardiac_clean GROUP BY Patient_ID HAVING COUNT(*) > 1) d
  ON c.Patient_ID = d.Patient_ID AND c.raw_id <> d.keep_id;

-- STEP 2: remove hidden line-break + spaces, and turn NA / N/A / null / unknown / - / empty into real NULL
UPDATE cardiac_clean SET Result = REPLACE(REPLACE(Result, CHAR(13), ''), CHAR(10), '');
UPDATE cardiac_clean SET
    Admission_Date = CASE WHEN TRIM(Admission_Date) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Admission_Date) END,
    Discharge_Date = CASE WHEN TRIM(Discharge_Date) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Discharge_Date) END,
    Hospital = CASE WHEN TRIM(Hospital) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Hospital) END,
    Governorate = CASE WHEN TRIM(Governorate) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Governorate) END,
    Department = CASE WHEN TRIM(Department) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Department) END,
    Attending_Doctor = CASE WHEN TRIM(Attending_Doctor) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Attending_Doctor) END,
    Admission_Type = CASE WHEN TRIM(Admission_Type) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Admission_Type) END,
    Age = CASE WHEN TRIM(Age) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Age) END,
    Gender = CASE WHEN TRIM(Gender) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Gender) END,
    Blood_Type = CASE WHEN TRIM(Blood_Type) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Blood_Type) END,
    BMI = CASE WHEN TRIM(BMI) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(BMI) END,
    Smoking_Status = CASE WHEN TRIM(Smoking_Status) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Smoking_Status) END,
    Diabetes_History = CASE WHEN TRIM(Diabetes_History) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Diabetes_History) END,
    Hypertension_History = CASE WHEN TRIM(Hypertension_History) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Hypertension_History) END,
    Family_History_Heart_Disease = CASE WHEN TRIM(Family_History_Heart_Disease) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Family_History_Heart_Disease) END,
    Cholesterol = CASE WHEN TRIM(Cholesterol) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Cholesterol) END,
    Chest_Pain_Type = CASE WHEN TRIM(Chest_Pain_Type) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Chest_Pain_Type) END,
    ECG_Result = CASE WHEN TRIM(ECG_Result) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(ECG_Result) END,
    Heart_Rate = CASE WHEN TRIM(Heart_Rate) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Heart_Rate) END,
    Systolic_BP = CASE WHEN TRIM(Systolic_BP) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Systolic_BP) END,
    Diastolic_BP = CASE WHEN TRIM(Diastolic_BP) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Diastolic_BP) END,
    Blood_Sugar = CASE WHEN TRIM(Blood_Sugar) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Blood_Sugar) END,
    CK_MB = CASE WHEN TRIM(CK_MB) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(CK_MB) END,
    Troponin = CASE WHEN TRIM(Troponin) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Troponin) END,
    Medication = CASE WHEN TRIM(Medication) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Medication) END,
    Insurance_Type = CASE WHEN TRIM(Insurance_Type) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Insurance_Type) END,
    Length_of_Stay_Days = CASE WHEN TRIM(Length_of_Stay_Days) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Length_of_Stay_Days) END,
    Treatment_Cost_EGP = CASE WHEN TRIM(Treatment_Cost_EGP) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Treatment_Cost_EGP) END,
    Discharge_Status = CASE WHEN TRIM(Discharge_Status) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Discharge_Status) END,
    Readmitted_30d = CASE WHEN TRIM(Readmitted_30d) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Readmitted_30d) END,
    Follow_Up_Required = CASE WHEN TRIM(Follow_Up_Required) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Follow_Up_Required) END,
    Result = CASE WHEN TRIM(Result) IN ('', '-', 'NA', 'N/A', 'null', 'unknown') THEN NULL ELSE TRIM(Result) END;

-- STEP 3: one clean spelling for every value (doctor names are written as First Last, without 'Dr.')
UPDATE cardiac_clean SET Hospital = CASE
    WHEN Hospital LIKE 'cairo central%' THEN 'Cairo Central Hospital'
    WHEN Hospital LIKE 'alexandria coastal%' THEN 'Alexandria Coastal Hospital'
    WHEN Hospital LIKE 'nile heart%' THEN 'Nile Heart Institute'
    WHEN Hospital LIKE 'giza general%' THEN 'Giza General Hospital'
    WHEN Hospital LIKE 'pyramids medical%' THEN 'Pyramids Medical Center'
    WHEN Hospital LIKE 'delta cardiac%' THEN 'Delta Cardiac Center'
    WHEN Hospital LIKE 'upper egypt medical%' THEN 'Upper Egypt Medical City'
    WHEN Hospital LIKE 'tanta university%' THEN 'Tanta University Hospital'
    WHEN Hospital LIKE 'aswan heart%' THEN 'Aswan Heart Center'
    WHEN Hospital LIKE 'suez canal%' THEN 'Suez Canal Hospital'
    WHEN Hospital LIKE 'luxor international%' THEN 'Luxor International Hospital'
    WHEN Hospital LIKE 'red sea%' THEN 'Red Sea Hospital' END;

UPDATE cardiac_clean SET Governorate = CASE
    WHEN Governorate LIKE '%cairo' THEN 'Cairo'       WHEN Governorate LIKE '%giza' THEN 'Giza'
    WHEN Governorate LIKE '%alexandria' THEN 'Alexandria' WHEN Governorate LIKE '%assiut' THEN 'Assiut'
    WHEN Governorate LIKE '%dakahlia' THEN 'Dakahlia' WHEN Governorate LIKE '%gharbia' THEN 'Gharbia'
    WHEN Governorate LIKE '%aswan' THEN 'Aswan'       WHEN Governorate LIKE '%ismailia' THEN 'Ismailia'
    WHEN Governorate LIKE '%luxor' THEN 'Luxor'       WHEN Governorate LIKE '%red sea' THEN 'Red Sea' END;

UPDATE cardiac_clean SET Department = CASE
    WHEN Department IN ('cardiology', 'cardiolgy', 'cardio') THEN 'Cardiology'
    WHEN Department IN ('internal medicine', 'internal med', 'im') THEN 'Internal Medicine'
    WHEN Department IN ('emergency', 'emergancy', 'er') THEN 'Emergency'
    WHEN Department IN ('icu', 'i.c.u', 'intensive care') THEN 'ICU'
    WHEN Department IN ('cardiac surgery', 'cardiac surg.', 'cts') THEN 'Cardiac Surgery' END;

UPDATE cardiac_clean SET Attending_Doctor = TRIM(REGEXP_REPLACE(Attending_Doctor, '^dr[.]? *', '', 1, 1, 'i'));
UPDATE cardiac_clean SET Attending_Doctor = CONCAT(
    UPPER(LEFT(SUBSTRING_INDEX(Attending_Doctor, ' ', 1), 1)), LOWER(SUBSTRING(SUBSTRING_INDEX(Attending_Doctor, ' ', 1), 2)), ' ',
    UPPER(LEFT(SUBSTRING_INDEX(Attending_Doctor, ' ', -1), 1)), LOWER(SUBSTRING(SUBSTRING_INDEX(Attending_Doctor, ' ', -1), 2)))
WHERE Attending_Doctor IS NOT NULL;

-- Gender: ASSUMPTION 1 = Male, 0 = Female
UPDATE cardiac_clean SET
    Gender = CASE WHEN Gender IN ('male', 'm', '1') THEN 'Male' WHEN Gender IN ('female', 'f', '0') THEN 'Female' END,
    Blood_Type = CASE WHEN REPLACE(REPLACE(UPPER(REPLACE(Blood_Type, ' ', '')), 'POSITIVE', '+'), 'NEGATIVE', '-')
                      IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')
                      THEN REPLACE(REPLACE(UPPER(REPLACE(Blood_Type, ' ', '')), 'POSITIVE', '+'), 'NEGATIVE', '-') END,
    Smoking_Status = CASE WHEN Smoking_Status IN ('non-smoker', 'non smoker', 'no', 'never') THEN 'Non-smoker'
                          WHEN Smoking_Status IN ('current', 'smoker', 'y') THEN 'Current'
                          WHEN Smoking_Status IN ('former', 'ex-smoker', 'ex smoker') THEN 'Former' END,
    Diabetes_History = CASE WHEN Diabetes_History IN ('yes','y','true','1') THEN 'Yes' WHEN Diabetes_History IN ('no','n','false','0') THEN 'No' END,
    Hypertension_History = CASE WHEN Hypertension_History IN ('yes','y','true','1') THEN 'Yes' WHEN Hypertension_History IN ('no','n','false','0') THEN 'No' END,
    Family_History_Heart_Disease = CASE WHEN Family_History_Heart_Disease IN ('yes','y','true','1') THEN 'Yes' WHEN Family_History_Heart_Disease IN ('no','n','false','0') THEN 'No' END,
    Readmitted_30d = CASE WHEN Readmitted_30d IN ('yes','y','true','1') THEN 'Yes' WHEN Readmitted_30d IN ('no','n','false','0') THEN 'No' END,
    Follow_Up_Required = CASE WHEN Follow_Up_Required IN ('yes','y','true','1') THEN 'Yes' WHEN Follow_Up_Required IN ('no','n','false','0') THEN 'No' END,
    Result = CASE WHEN Result IN ('positive', 'pos', '1') THEN 'Positive' WHEN Result IN ('negative', 'neg', '0') THEN 'Negative' END;

-- STEP 4: dates (5 formats: dd/mm/yyyy | mm-dd-yyyy | Oct 02, 2024 | 28-Dec-25 | 24-Sept-23)
UPDATE cardiac_clean SET
    admission_dt = CASE
        WHEN Admission_Date REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'          THEN STR_TO_DATE(Admission_Date, '%d/%m/%Y')
        WHEN Admission_Date REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'          THEN STR_TO_DATE(Admission_Date, '%m-%d-%Y')
        WHEN Admission_Date REGEXP '^[A-Za-z]{3} [0-9]{2}, [0-9]{4}$'      THEN STR_TO_DATE(Admission_Date, '%b %d, %Y')
        WHEN Admission_Date REGEXP '^[0-9]{2}-[A-Za-z]{3,4}-[0-9]{2}$'     THEN STR_TO_DATE(REPLACE(Admission_Date, 'Sept', 'Sep'), '%d-%b-%y')
    END,
    discharge_dt = CASE
        WHEN Discharge_Date REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'          THEN STR_TO_DATE(Discharge_Date, '%d/%m/%Y')
        WHEN Discharge_Date REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'          THEN STR_TO_DATE(Discharge_Date, '%m-%d-%Y')
        WHEN Discharge_Date REGEXP '^[A-Za-z]{3} [0-9]{2}, [0-9]{4}$'      THEN STR_TO_DATE(Discharge_Date, '%b %d, %Y')
        WHEN Discharge_Date REGEXP '^[0-9]{2}-[A-Za-z]{3,4}-[0-9]{2}$'     THEN STR_TO_DATE(REPLACE(Discharge_Date, 'Sept', 'Sep'), '%d-%b-%y')
    END;

-- STEP 5: text to numbers ('215 mg/dL' -> 215, 'EGP 15585' -> 15585, '9,310.01' -> 9310.01, Troponin '<0.001' / 'high')
UPDATE cardiac_clean SET
    Cholesterol = REGEXP_REPLACE(Cholesterol, '[^0-9.-]', ''),
    Treatment_Cost_EGP = REGEXP_REPLACE(Treatment_Cost_EGP, '[^0-9.-]', ''),
    trop_flag = CASE WHEN Troponin LIKE '<%' THEN 'Below detection limit' WHEN Troponin = 'high' THEN 'Reported as High (no value)' END,
    trop_n = CASE WHEN Troponin REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Troponin AS DECIMAL(14,4))
                  WHEN Troponin LIKE '<%' THEN CAST(SUBSTRING(Troponin, 2) AS DECIMAL(14,4)) / 2 END;
UPDATE cardiac_clean SET
    age_n = CASE WHEN Age REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Age AS DECIMAL(14,3)) END,
    bmi_n = CASE WHEN BMI REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(BMI AS DECIMAL(14,3)) END,
    chol_n = CASE WHEN Cholesterol REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Cholesterol AS DECIMAL(14,3)) END,
    hr_n = CASE WHEN Heart_Rate REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Heart_Rate AS DECIMAL(14,3)) END,
    sbp_n = CASE WHEN Systolic_BP REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Systolic_BP AS DECIMAL(14,3)) END,
    dbp_n = CASE WHEN Diastolic_BP REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Diastolic_BP AS DECIMAL(14,3)) END,
    sugar_n = CASE WHEN Blood_Sugar REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Blood_Sugar AS DECIMAL(14,3)) END,
    ckmb_n = CASE WHEN CK_MB REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(CK_MB AS DECIMAL(14,3)) END,
    los_n = CASE WHEN Length_of_Stay_Days REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Length_of_Stay_Days AS DECIMAL(14,3)) END,
    cost_n = CASE WHEN Treatment_Cost_EGP REGEXP '^-?[0-9]+([.][0-9]+)?$' THEN CAST(Treatment_Cost_EGP AS DECIMAL(14,3)) END;

-- STEP 6: impossible values -> NULL first (they are filled in step 8)
-- Blood sugar: values below 35 are mmol/L, convert to mg/dL (x 18.0182)
UPDATE cardiac_clean SET sugar_n = ROUND(sugar_n * 18.0182, 1) WHERE sugar_n > 0 AND sugar_n < 35;
UPDATE cardiac_clean SET
    age_n   = CASE WHEN age_n   BETWEEN 18 AND 100 THEN age_n END,
    bmi_n   = CASE WHEN bmi_n   BETWEEN 10 AND 70 THEN bmi_n END,
    chol_n  = CASE WHEN chol_n  BETWEEN 80 AND 500 THEN chol_n END,
    hr_n    = CASE WHEN hr_n    BETWEEN 25 AND 220 THEN hr_n END,
    sbp_n   = CASE WHEN sbp_n   BETWEEN 60 AND 260 THEN sbp_n END,
    dbp_n   = CASE WHEN dbp_n   BETWEEN 30 AND 150 THEN dbp_n END,
    sugar_n = CASE WHEN sugar_n BETWEEN 40 AND 600 THEN sugar_n END,
    ckmb_n  = CASE WHEN ckmb_n  BETWEEN 0 AND 300 THEN ckmb_n END,
    trop_n  = CASE WHEN trop_n  BETWEEN 0 AND 25 THEN trop_n END,
    los_n   = CASE WHEN los_n   BETWEEN 1 AND 60 THEN los_n END,
    cost_n  = CASE WHEN cost_n  > 0 AND cost_n <= 500000 THEN cost_n END;
UPDATE cardiac_clean SET sbp_n = NULL, dbp_n = NULL WHERE sbp_n <= dbp_n;   -- systolic must be above diastolic

-- STEP 7: stay + discharge date must agree (the discharge date column is the damaged one)
UPDATE cardiac_clean SET los_n = DATEDIFF(discharge_dt, admission_dt)
WHERE los_n IS NULL AND discharge_dt IS NOT NULL AND DATEDIFF(discharge_dt, admission_dt) BETWEEN 1 AND 60;
UPDATE cardiac_clean SET dis_rebuilt = 1
WHERE los_n IS NOT NULL AND (discharge_dt IS NULL OR discharge_dt <> DATE_ADD(admission_dt, INTERVAL CAST(los_n AS SIGNED) DAY));
UPDATE cardiac_clean SET discharge_dt = DATE_ADD(admission_dt, INTERVAL CAST(los_n AS SIGNED) DAY) WHERE dis_rebuilt = 1;
UPDATE cardiac_clean SET discharge_dt = NULL WHERE los_n IS NULL;

-- STEP 8: fill the missing NUMBERS (same approach as the Excel project)
--   * average  -> columns with a symmetric shape: age, BMI, cholesterol, heart rate, blood pressure
--   * median   -> skewed columns, where a few huge values pull the average up: cost, blood sugar, CK-MB, troponin
--   The fill value is calculated from the valid (already cleaned) values only.
--   NOT filled: text columns (they stay NULL and show as 'Unknown'), dates, length of stay,
--   and troponin written as 'high' (it already has a flag, and filling it with a normal value would be wrong).
-- 8.1 mark every row that will receive at least one filled value (so it can always be traced or excluded)
UPDATE cardiac_clean SET any_imputed = 1
WHERE age_n IS NULL OR bmi_n IS NULL OR chol_n IS NULL OR hr_n IS NULL OR sbp_n IS NULL OR dbp_n IS NULL
   OR sugar_n IS NULL OR ckmb_n IS NULL OR cost_n IS NULL OR (trop_n IS NULL AND trop_flag IS NULL);

-- 8.2 calculate the fill values
SELECT ROUND(AVG(age_n)), ROUND(AVG(bmi_n), 1), ROUND(AVG(chol_n)), ROUND(AVG(hr_n)), ROUND(AVG(sbp_n)), ROUND(AVG(dbp_n))
INTO @avg_age, @avg_bmi, @avg_chol, @avg_hr, @avg_sbp, @avg_dbp FROM cardiac_clean;

SELECT sugar_n INTO @med_sugar FROM (SELECT sugar_n, ROW_NUMBER() OVER (ORDER BY sugar_n) AS rn, COUNT(*) OVER () AS cnt
    FROM cardiac_clean WHERE sugar_n IS NOT NULL) t WHERE rn = FLOOR((cnt + 1) / 2);
SELECT ckmb_n INTO @med_ckmb FROM (SELECT ckmb_n, ROW_NUMBER() OVER (ORDER BY ckmb_n) AS rn, COUNT(*) OVER () AS cnt
    FROM cardiac_clean WHERE ckmb_n IS NOT NULL) t WHERE rn = FLOOR((cnt + 1) / 2);
SELECT trop_n INTO @med_trop FROM (SELECT trop_n, ROW_NUMBER() OVER (ORDER BY trop_n) AS rn, COUNT(*) OVER () AS cnt
    FROM cardiac_clean WHERE trop_n IS NOT NULL) t WHERE rn = FLOOR((cnt + 1) / 2);
SELECT cost_n INTO @med_cost FROM (SELECT cost_n, ROW_NUMBER() OVER (ORDER BY cost_n) AS rn, COUNT(*) OVER () AS cnt
    FROM cardiac_clean WHERE cost_n IS NOT NULL) t WHERE rn = FLOOR((cnt + 1) / 2);

-- 8.3 fill
UPDATE cardiac_clean SET
    age_n   = COALESCE(age_n, @avg_age),     bmi_n  = COALESCE(bmi_n, @avg_bmi),   chol_n = COALESCE(chol_n, @avg_chol),
    hr_n    = COALESCE(hr_n, @avg_hr),       sbp_n  = COALESCE(sbp_n, @avg_sbp),   dbp_n  = COALESCE(dbp_n, @avg_dbp),
    sugar_n = COALESCE(sugar_n, @med_sugar), ckmb_n = COALESCE(ckmb_n, @med_ckmb), cost_n = COALESCE(cost_n, @med_cost),
    trop_n  = CASE WHEN trop_n IS NULL AND trop_flag IS NULL THEN @med_trop ELSE trop_n END;

-- 8.4 safety: a filled blood pressure must still obey "systolic above diastolic"
UPDATE cardiac_clean SET dbp_n = sbp_n - 1 WHERE sbp_n <= dbp_n;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS clean_rows FROM cardiac_clean;    -- must be 51000
