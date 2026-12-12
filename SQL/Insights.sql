USE cardiac_db;

-- INSIGHT 1: age and smoking
SELECT Age_Group,
       COUNT(*) AS patients,
       ROUND(100 * AVG(CASE WHEN Smoking_Status = 'Non-smoker' THEN Result_Flag END), 1) AS nonsmoker_positive_pct,
       ROUND(100 * AVG(CASE WHEN Smoking_Status = 'Current'    THEN Result_Flag END), 1) AS smoker_positive_pct,
       ROUND(100 * AVG(CASE WHEN Smoking_Status = 'Current'    THEN Result_Flag END)
           - 100 * AVG(CASE WHEN Smoking_Status = 'Non-smoker' THEN Result_Flag END), 1) AS gap_points
FROM vw_cardiac_analysis
GROUP BY Age_Group
ORDER BY MIN(Age);

-- INSIGHT 2: heart-muscle blood tests (Troponin and CK-MB) vs the result
SELECT CASE WHEN Troponin_Status = 'Normal' AND CK_MB_Status = 'Normal' THEN '1. Both tests normal'
            WHEN Troponin_Status = 'Normal'                              THEN '2. Only CK-MB abnormal'
            WHEN CK_MB_Status = 'Normal'                                 THEN '3. Only Troponin abnormal'
            ELSE '4. Both tests abnormal' END AS blood_tests,
       COUNT(*) AS patients,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_patients,
       ROUND(100 * AVG(Result_Flag), 1) AS positive_pct
FROM vw_cardiac_analysis
GROUP BY blood_tests
ORDER BY blood_tests;

-- INSIGHT 3: where the money goes
SELECT Department,
       COUNT(*) AS admissions,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_admissions,
       ROUND(AVG(Treatment_Cost_EGP)) AS avg_cost_egp,
       ROUND(100 * SUM(Treatment_Cost_EGP) / SUM(SUM(Treatment_Cost_EGP)) OVER (), 1) AS pct_of_total_cost
FROM vw_cardiac_analysis
GROUP BY Department
ORDER BY pct_of_total_cost DESC;
