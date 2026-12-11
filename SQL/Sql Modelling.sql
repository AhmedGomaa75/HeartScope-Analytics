-- ===== PART B: star schema like the Excel model + views (run Part A first) =====
-- Tables:  Dim_Date, Dim_Doctor, Dim_Facility, Dim_Clinical, Dim_Care, Dim_Patient  ->  Fact_Admission
USE cardiac_db;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Fact_Admission; DROP TABLE IF EXISTS Dim_Date; DROP TABLE IF EXISTS Dim_Patient;
DROP TABLE IF EXISTS Dim_Doctor; DROP TABLE IF EXISTS Dim_Facility; DROP TABLE IF EXISTS Dim_Clinical; DROP TABLE IF EXISTS Dim_Care;
DROP TABLE IF EXISTS fact_admission; DROP TABLE IF EXISTS dim_date; DROP TABLE IF EXISTS dim_patient;
DROP TABLE IF EXISTS dim_doctor; DROP TABLE IF EXISTS dim_hospital; DROP TABLE IF EXISTS dim_visit; DROP TABLE IF EXISTS dim_clinical;
DROP TABLE IF EXISTS model_source;
SET FOREIGN_KEY_CHECKS = 1;

-- STEP 0: one helper table where every category rule is written ONCE (age group, BMI category, BP category ...)
CREATE TABLE model_source AS
SELECT c.Patient_ID, c.admission_dt, c.discharge_dt,
       COALESCE(c.Hospital, 'Unknown') AS Hospital, COALESCE(c.Governorate, 'Unknown') AS Governorate,
       COALESCE(c.Department, 'Unknown') AS Department, COALESCE(c.Attending_Doctor, 'Unknown') AS Attending_Doctor,
       COALESCE(c.Admission_Type, 'Unknown') AS Admission_Type, COALESCE(c.Medication, 'Unknown') AS Medication,
       COALESCE(c.Insurance_Type, 'Unknown') AS Insurance_Type, COALESCE(c.Discharge_Status, 'Unknown') AS Discharge_Status,
       COALESCE(c.Readmitted_30d, 'Unknown') AS Readmitted_30d, COALESCE(c.Follow_Up_Required, 'Unknown') AS Follow_Up_Required,
       COALESCE(c.Chest_Pain_Type, 'Unknown') AS Chest_Pain_Type, COALESCE(c.ECG_Result, 'Unknown') AS ECG_Result,
       COALESCE(c.Result, 'Unknown') AS Result,
       COALESCE(c.Gender, 'Unknown') AS Gender, COALESCE(c.Blood_Type, 'Unknown') AS Blood_Type,
       COALESCE(c.Smoking_Status, 'Unknown') AS Smoking_Status, COALESCE(c.Diabetes_History, 'Unknown') AS Diabetes_History,
       COALESCE(c.Hypertension_History, 'Unknown') AS Hypertension_History,
       COALESCE(c.Family_History_Heart_Disease, 'Unknown') AS Family_History_Heart_Disease,
       c.age_n AS Age, c.bmi_n AS BMI, c.chol_n AS Cholesterol, c.hr_n AS Heart_Rate, c.sbp_n AS Systolic_BP, c.dbp_n AS Diastolic_BP,
       c.sugar_n AS Blood_Sugar, c.ckmb_n AS CK_MB, c.trop_n AS Troponin, c.los_n AS Length_of_Stay_Days, c.cost_n AS Treatment_Cost_EGP,
       CASE WHEN c.age_n IS NULL THEN 'Unknown' WHEN c.age_n < 40 THEN 'Young Adult' WHEN c.age_n < 60 THEN 'Adult'
            WHEN c.age_n < 75 THEN 'Older Adult' ELSE 'Elderly' END AS Age_Group,
       CASE WHEN c.bmi_n IS NULL THEN 'Unknown' WHEN c.bmi_n < 18.5 THEN 'Underweight' WHEN c.bmi_n < 25 THEN 'Normal'
            WHEN c.bmi_n < 30 THEN 'Overweight' ELSE 'Obese' END AS BMI_Category,
       CASE WHEN c.chol_n IS NULL THEN 'Unknown' WHEN c.chol_n < 200 THEN 'Desirable'
            WHEN c.chol_n < 240 THEN 'Borderline High' ELSE 'High' END AS Cholesterol_Status,
       CASE WHEN c.sbp_n IS NULL OR c.dbp_n IS NULL THEN 'Unknown'
            WHEN c.sbp_n > 180 OR c.dbp_n > 120 THEN 'Hypertensive Crisis'
            WHEN c.sbp_n >= 140 OR c.dbp_n >= 90 THEN 'Hypertension Stage 2'
            WHEN c.sbp_n >= 130 OR c.dbp_n >= 80 THEN 'Hypertension Stage 1'
            WHEN c.sbp_n >= 120 THEN 'Elevated' ELSE 'Normal' END AS BP_Category,
       CASE WHEN c.sugar_n IS NULL THEN 'Unknown' WHEN c.sugar_n < 100 THEN 'Normal'
            WHEN c.sugar_n < 126 THEN 'Pre-diabetic range' ELSE 'Diabetic range' END AS Blood_Sugar_Category,
       CASE WHEN c.ckmb_n IS NULL THEN 'Unknown' WHEN c.ckmb_n <= 5 THEN 'Normal'
            WHEN c.ckmb_n <= 25 THEN 'Elevated' ELSE 'High' END AS CK_MB_Status,
       CASE WHEN c.trop_flag = 'Reported as High (no value)' THEN 'High' WHEN c.trop_n IS NULL THEN 'Unknown'
            WHEN c.trop_n < 0.04 THEN 'Normal' WHEN c.trop_n <= 0.4 THEN 'Elevated' ELSE 'High' END AS Troponin_Status,
       CASE WHEN c.cost_n IS NULL THEN 'Unknown' WHEN c.cost_n < 10000 THEN 'Low Cost'
            WHEN c.cost_n < 50000 THEN 'Moderate Cost' ELSE 'High Cost' END AS Cost_Tier
FROM cardiac_clean c;

-- DIM_DATE (WHEN): one row per day, linked to the fact by Admission_Date
CREATE TABLE Dim_Date (
    Admission_Date DATE PRIMARY KEY, Year SMALLINT, Quarter CHAR(2), Month_Name VARCHAR(10), Day_Name VARCHAR(10), Day_Type VARCHAR(8));
SET SESSION cte_max_recursion_depth = 5000;
INSERT INTO Dim_Date
WITH RECURSIVE d (dt) AS (SELECT DATE('2023-01-01') UNION ALL SELECT DATE_ADD(dt, INTERVAL 1 DAY) FROM d WHERE dt < '2025-12-31')
SELECT dt, YEAR(dt), CONCAT('Q', QUARTER(dt)), MONTHNAME(dt), DAYNAME(dt),
       IF(DAYOFWEEK(dt) IN (6, 7), 'Weekend', 'Weekday') FROM d;      -- Egypt weekend = Friday + Saturday

-- DIM_DOCTOR (WHO treats)
CREATE TABLE Dim_Doctor (Doctor_key INT AUTO_INCREMENT PRIMARY KEY, Attending_Doctor VARCHAR(40) NOT NULL UNIQUE);
INSERT INTO Dim_Doctor (Attending_Doctor) SELECT DISTINCT Attending_Doctor FROM model_source ORDER BY 1;

-- DIM_FACILITY (WHERE)
CREATE TABLE Dim_Facility (Facility_key INT AUTO_INCREMENT PRIMARY KEY, Hospital VARCHAR(60), Governorate VARCHAR(30),
                           Department VARCHAR(30), UNIQUE KEY uq_facility (Hospital, Governorate, Department));
INSERT INTO Dim_Facility (Hospital, Governorate, Department)
SELECT DISTINCT Hospital, Governorate, Department FROM model_source ORDER BY 1, 2, 3;

-- DIM_CLINICAL (WHAT - the medical picture and the result)
CREATE TABLE Dim_Clinical (Clinical_key INT AUTO_INCREMENT PRIMARY KEY, Chest_Pain_Type VARCHAR(30), ECG_Result VARCHAR(30),
                           CK_MB_Status VARCHAR(15), Troponin_Status VARCHAR(15), Result VARCHAR(10),
                           UNIQUE KEY uq_clinical (Chest_Pain_Type, ECG_Result, CK_MB_Status, Troponin_Status, Result));
INSERT INTO Dim_Clinical (Chest_Pain_Type, ECG_Result, CK_MB_Status, Troponin_Status, Result)
SELECT DISTINCT Chest_Pain_Type, ECG_Result, CK_MB_Status, Troponin_Status, Result FROM model_source ORDER BY 1, 2, 3, 4, 5;

-- DIM_CARE (WHAT - how the patient was admitted, treated and discharged)
CREATE TABLE Dim_Care (Care_key INT AUTO_INCREMENT PRIMARY KEY, Admission_Type VARCHAR(20), Medication VARCHAR(30),
                       Insurance_Type VARCHAR(20), Discharge_Status VARCHAR(30), Readmitted_30d VARCHAR(10), Follow_Up_Required VARCHAR(10),
                       UNIQUE KEY uq_care (Admission_Type, Medication, Insurance_Type, Discharge_Status, Readmitted_30d, Follow_Up_Required));
INSERT INTO Dim_Care (Admission_Type, Medication, Insurance_Type, Discharge_Status, Readmitted_30d, Follow_Up_Required)
SELECT DISTINCT Admission_Type, Medication, Insurance_Type, Discharge_Status, Readmitted_30d, Follow_Up_Required
FROM model_source ORDER BY 1, 2, 3, 4, 5, 6;

-- DIM_PATIENT (WHO) - Patient_ID is the key, same as in Excel
CREATE TABLE Dim_Patient (
    Patient_ID VARCHAR(12) PRIMARY KEY, Age TINYINT UNSIGNED, Age_Group VARCHAR(15), Gender VARCHAR(10), Blood_Type VARCHAR(10),
    BMI_Category VARCHAR(15), Smoking_Status VARCHAR(20), Diabetes_History VARCHAR(10), Hypertension_History VARCHAR(10),
    Family_History_Heart_Disease VARCHAR(10), Cholesterol_Status VARCHAR(15), BP_Category VARCHAR(25), Blood_Sugar_Category VARCHAR(20));
INSERT INTO Dim_Patient
SELECT Patient_ID, Age, Age_Group, Gender, Blood_Type, BMI_Category, Smoking_Status, Diabetes_History, Hypertension_History,
       Family_History_Heart_Disease, Cholesterol_Status, BP_Category, Blood_Sugar_Category
FROM model_source ORDER BY Patient_ID;

-- FACT_ADMISSION: one row = one patient admission (keys + dates + numbers, same columns as the Excel fact)
CREATE TABLE Fact_Admission (
    Patient_ID VARCHAR(12) PRIMARY KEY,
    Facility_key INT NOT NULL, Doctor_key INT NOT NULL, Clinical_key INT NOT NULL, Care_key INT NOT NULL,
    Admission_Date DATE NOT NULL, Discharge_Date DATE NULL,
    BMI DECIMAL(5,1), Cholesterol SMALLINT UNSIGNED, Heart_Rate SMALLINT UNSIGNED, Systolic_BP SMALLINT UNSIGNED,
    Diastolic_BP SMALLINT UNSIGNED, Blood_Sugar DECIMAL(5,1), CK_MB DECIMAL(6,2), Troponin DECIMAL(8,4),
    Length_of_Stay_Days TINYINT UNSIGNED, Treatment_Cost_EGP DECIMAL(12,2), Cost_Tier VARCHAR(15),
    FOREIGN KEY (Patient_ID)     REFERENCES Dim_Patient  (Patient_ID),
    FOREIGN KEY (Facility_key)   REFERENCES Dim_Facility (Facility_key),
    FOREIGN KEY (Doctor_key)     REFERENCES Dim_Doctor   (Doctor_key),
    FOREIGN KEY (Clinical_key)   REFERENCES Dim_Clinical (Clinical_key),
    FOREIGN KEY (Care_key)       REFERENCES Dim_Care     (Care_key),
    FOREIGN KEY (Admission_Date) REFERENCES Dim_Date     (Admission_Date));

INSERT INTO Fact_Admission
SELECT m.Patient_ID, f.Facility_key, d.Doctor_key, k.Clinical_key, c.Care_key, m.admission_dt, m.discharge_dt,
       m.BMI, m.Cholesterol, m.Heart_Rate, m.Systolic_BP, m.Diastolic_BP, m.Blood_Sugar, m.CK_MB, m.Troponin,
       m.Length_of_Stay_Days, m.Treatment_Cost_EGP, m.Cost_Tier
FROM model_source m
JOIN Dim_Facility f ON f.Hospital = m.Hospital AND f.Governorate = m.Governorate AND f.Department = m.Department
JOIN Dim_Doctor d   ON d.Attending_Doctor = m.Attending_Doctor
JOIN Dim_Clinical k ON k.Chest_Pain_Type = m.Chest_Pain_Type AND k.ECG_Result = m.ECG_Result AND k.CK_MB_Status = m.CK_MB_Status
                   AND k.Troponin_Status = m.Troponin_Status AND k.Result = m.Result
JOIN Dim_Care c     ON c.Admission_Type = m.Admission_Type AND c.Medication = m.Medication AND c.Insurance_Type = m.Insurance_Type
                   AND c.Discharge_Status = m.Discharge_Status AND c.Readmitted_30d = m.Readmitted_30d
                   AND c.Follow_Up_Required = m.Follow_Up_Required;

DROP TABLE model_source;

-- VIEW 1: the flat table (like Table1 in Excel) - every column of the model in one place + 4 helper flags (0/1)
CREATE OR REPLACE VIEW vw_cardiac_analysis AS
SELECT f.Patient_ID, f.Admission_Date, f.Discharge_Date, fa.Hospital, fa.Governorate, fa.Department, d.Attending_Doctor, ca.Admission_Type,
       p.Age, p.Age_Group, p.Gender, p.Blood_Type, f.BMI, p.BMI_Category, p.Smoking_Status, p.Diabetes_History, p.Hypertension_History,
       p.Family_History_Heart_Disease, f.Cholesterol, p.Cholesterol_Status, cl.Chest_Pain_Type, cl.ECG_Result, f.Heart_Rate,
       f.Systolic_BP, f.Diastolic_BP, p.BP_Category, f.Blood_Sugar, p.Blood_Sugar_Category, f.CK_MB, cl.CK_MB_Status,
       f.Troponin, cl.Troponin_Status, ca.Medication, ca.Insurance_Type, f.Length_of_Stay_Days, f.Treatment_Cost_EGP, f.Cost_Tier,
       ca.Discharge_Status, ca.Readmitted_30d, ca.Follow_Up_Required, cl.Result,
       IF(cl.Result = 'Positive', 1, 0) AS Result_Flag, IF(ca.Readmitted_30d = 'Yes', 1, 0) AS Readmitted_Flag,
       IF(ca.Follow_Up_Required = 'Yes', 1, 0) AS Follow_Up_Flag, IF(ca.Discharge_Status = 'Deceased', 1, 0) AS Deceased_Flag
FROM Fact_Admission f
JOIN Dim_Patient  p  ON p.Patient_ID = f.Patient_ID
JOIN Dim_Facility fa ON fa.Facility_key = f.Facility_key
JOIN Dim_Doctor   d  ON d.Doctor_key = f.Doctor_key
JOIN Dim_Clinical cl ON cl.Clinical_key = f.Clinical_key
JOIN Dim_Care     ca ON ca.Care_key = f.Care_key;

-- VIEW 2: headline KPIs (Readmission_Rate_Pct is the "Readmission Rate" measure of the Excel model)
CREATE OR REPLACE VIEW vw_kpi_summary AS
SELECT COUNT(*) AS total_admissions, ROUND(AVG(Age), 1) AS avg_age, ROUND(AVG(Length_of_Stay_Days), 2) AS avg_stay_days,
       ROUND(AVG(Treatment_Cost_EGP)) AS avg_cost_egp, ROUND(SUM(Treatment_Cost_EGP)) AS total_cost_egp,
       ROUND(100 * AVG(Result_Flag), 1) AS positive_pct, ROUND(100 * AVG(Deceased_Flag), 2) AS mortality_pct,
       ROUND(100 * AVG(Readmitted_Flag), 2) AS Readmission_Rate_Pct, ROUND(100 * AVG(Follow_Up_Flag), 1) AS follow_up_pct
FROM vw_cardiac_analysis;

-- VIEWS 3-10: summary tables for the pivots and charts
CREATE OR REPLACE VIEW vw_by_month AS
SELECT DATE_FORMAT(Admission_Date, '%Y-%m') AS admission_year_month, COUNT(*) AS admissions,
       ROUND(AVG(Length_of_Stay_Days), 2) AS avg_stay_days, ROUND(SUM(Treatment_Cost_EGP)) AS total_cost_egp
FROM vw_cardiac_analysis GROUP BY DATE_FORMAT(Admission_Date, '%Y-%m');

CREATE OR REPLACE VIEW vw_by_hospital AS
SELECT Hospital, Governorate, COUNT(*) AS admissions, ROUND(AVG(Length_of_Stay_Days), 2) AS avg_stay_days,
       ROUND(AVG(Treatment_Cost_EGP)) AS avg_cost_egp, ROUND(100 * AVG(Deceased_Flag), 2) AS mortality_pct,
       ROUND(100 * AVG(Readmitted_Flag), 2) AS readmission_pct, ROUND(100 * AVG(Result_Flag), 1) AS positive_pct
FROM vw_cardiac_analysis GROUP BY Hospital, Governorate;

CREATE OR REPLACE VIEW vw_by_department AS
SELECT Department, COUNT(*) AS admissions, ROUND(AVG(Length_of_Stay_Days), 2) AS avg_stay_days,
       ROUND(AVG(Treatment_Cost_EGP)) AS avg_cost_egp, ROUND(100 * AVG(Deceased_Flag), 2) AS mortality_pct
FROM vw_cardiac_analysis GROUP BY Department;

CREATE OR REPLACE VIEW vw_by_age_gender AS
SELECT Age_Group, Gender, COUNT(*) AS admissions, ROUND(100 * AVG(Result_Flag), 1) AS positive_pct,
       ROUND(AVG(Treatment_Cost_EGP)) AS avg_cost_egp FROM vw_cardiac_analysis GROUP BY Age_Group, Gender;

CREATE OR REPLACE VIEW vw_risk_factors AS
SELECT 'Smoking' AS risk_factor, Smoking_Status AS factor_value, COUNT(*) AS patients, ROUND(100 * AVG(Result_Flag), 1) AS positive_pct
FROM vw_cardiac_analysis GROUP BY Smoking_Status
UNION ALL SELECT 'Family history', Family_History_Heart_Disease, COUNT(*), ROUND(100 * AVG(Result_Flag), 1)
FROM vw_cardiac_analysis GROUP BY Family_History_Heart_Disease
UNION ALL SELECT 'Diabetes history', Diabetes_History, COUNT(*), ROUND(100 * AVG(Result_Flag), 1)
FROM vw_cardiac_analysis GROUP BY Diabetes_History
UNION ALL SELECT 'Hypertension history', Hypertension_History, COUNT(*), ROUND(100 * AVG(Result_Flag), 1)
FROM vw_cardiac_analysis GROUP BY Hypertension_History
UNION ALL SELECT 'BMI category', BMI_Category, COUNT(*), ROUND(100 * AVG(Result_Flag), 1)
FROM vw_cardiac_analysis GROUP BY BMI_Category;

CREATE OR REPLACE VIEW vw_clinical_status AS
SELECT 'Cholesterol' AS indicator, Cholesterol_Status AS status, COUNT(*) AS patients FROM vw_cardiac_analysis GROUP BY Cholesterol_Status
UNION ALL SELECT 'Blood pressure', BP_Category, COUNT(*) FROM vw_cardiac_analysis GROUP BY BP_Category
UNION ALL SELECT 'Blood sugar', Blood_Sugar_Category, COUNT(*) FROM vw_cardiac_analysis GROUP BY Blood_Sugar_Category
UNION ALL SELECT 'CK-MB', CK_MB_Status, COUNT(*) FROM vw_cardiac_analysis GROUP BY CK_MB_Status
UNION ALL SELECT 'Troponin', Troponin_Status, COUNT(*) FROM vw_cardiac_analysis GROUP BY Troponin_Status;

CREATE OR REPLACE VIEW vw_discharge_outcomes AS
SELECT Admission_Type, Discharge_Status, COUNT(*) AS patients FROM vw_cardiac_analysis GROUP BY Admission_Type, Discharge_Status;

CREATE OR REPLACE VIEW vw_by_doctor AS
SELECT Attending_Doctor, COUNT(*) AS patients, ROUND(AVG(Length_of_Stay_Days), 2) AS avg_stay_days,
       ROUND(100 * AVG(Deceased_Flag), 2) AS mortality_pct, ROUND(AVG(Treatment_Cost_EGP)) AS avg_cost_egp
FROM vw_cardiac_analysis GROUP BY Attending_Doctor;

-- RESULTS
SELECT * FROM vw_kpi_summary;
SELECT 'Fact_Admission' AS tbl, COUNT(*) AS row_count FROM Fact_Admission UNION ALL SELECT 'Dim_Patient', COUNT(*) FROM Dim_Patient
UNION ALL SELECT 'Dim_Doctor', COUNT(*) FROM Dim_Doctor UNION ALL SELECT 'Dim_Facility', COUNT(*) FROM Dim_Facility
UNION ALL SELECT 'Dim_Clinical', COUNT(*) FROM Dim_Clinical UNION ALL SELECT 'Dim_Care', COUNT(*) FROM Dim_Care
UNION ALL SELECT 'Dim_Date', COUNT(*) FROM Dim_Date;
