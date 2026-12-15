create database healthcare;
use healthcare;
SELECT COUNT(*) 
FROM patient;

-- Q1: Find readmission rate by primary diagnosis

SELECT
    diag_1 AS Primary_Diagnosis,
    COUNT(*) AS Total_Encounters,
    SUM(readmission_30_days) AS Readmissions,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY diag_1
ORDER BY Readmission_Rate DESC;

-- Q2: Find top 10 diagnoses by readmission count

SELECT
    diag_1 AS Primary_Diagnosis,
    SUM(readmission_30_days) AS Total_Readmissions
FROM patient
GROUP BY diag_1
ORDER BY Total_Readmissions DESC
LIMIT 10;

-- Q3: Find top 10 diagnoses by total encounters

SELECT
    diag_1 AS Primary_Diagnosis,
    COUNT(*) AS Total_Encounters
FROM patient
GROUP BY diag_1
ORDER BY Total_Encounters DESC
LIMIT 10;

-- Q4: Compare diagnosis-wise readmission rate with overall rate

SELECT
    diag_1 AS Primary_Diagnosis,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY diag_1
HAVING AVG(readmission_30_days) >
       (SELECT AVG(readmission_30_days) FROM patient)
ORDER BY Readmission_Rate DESC;


-- Q5: Find readmission rate by age group

SELECT
    age AS Age_Group,
    COUNT(*) AS Total_Encounters,
    SUM(readmission_30_days) AS Readmissions,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY age
ORDER BY Readmission_Rate DESC;


-- Q6: Find readmission count by age group

SELECT
    age AS Age_Group,
    SUM(readmission_30_days) AS Total_Readmissions
FROM patient
GROUP BY age
ORDER BY Total_Readmissions DESC;


-- Q7: Find total encounters by age group

SELECT
    age AS Age_Group,
    COUNT(*) AS Total_Encounters
FROM patient
GROUP BY age
ORDER BY Total_Encounters DESC;


-- Q8: Identify age groups with readmission rate above 10%

SELECT
    age AS Age_Group,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY age
HAVING AVG(readmission_30_days) * 100 > 10
ORDER BY Readmission_Rate DESC;


-- Q9: Find readmission rate by payer code

SELECT
    payer_code AS Payer_Code,
    COUNT(*) AS Total_Encounters,
    SUM(readmission_30_days) AS Readmissions,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY payer_code
ORDER BY Readmission_Rate DESC;


-- Q10: Find readmission count by payer code

SELECT
    payer_code AS Payer_Code,
    SUM(readmission_30_days) AS Total_Readmissions
FROM patient
GROUP BY payer_code
ORDER BY Total_Readmissions DESC;


-- Q11: Find total encounters by payer code

SELECT
    payer_code AS Payer_Code,
    COUNT(*) AS Total_Encounters
FROM patient
GROUP BY payer_code
ORDER BY Total_Encounters DESC;


-- Q12: Identify payer codes with readmission rate above 10%

SELECT
    payer_code AS Payer_Code,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY payer_code
HAVING AVG(readmission_30_days) * 100 > 10
ORDER BY Readmission_Rate DESC;


-- Q13: Find readmission rate by previous admission group

SELECT
    previous_admission_group,
    COUNT(*) AS Total_Encounters,
    SUM(readmission_30_days) AS Readmissions,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY previous_admission_group
ORDER BY Readmission_Rate DESC;


-- Q14: Find readmission count by previous admission group

SELECT
    previous_admission_group,
    SUM(readmission_30_days) AS Total_Readmissions
FROM patient
GROUP BY previous_admission_group
ORDER BY Total_Readmissions DESC;


-- Q15: Find total encounters by previous admission group

SELECT
    previous_admission_group,
    COUNT(*) AS Total_Encounters
FROM patient
GROUP BY previous_admission_group
ORDER BY Total_Encounters DESC;


-- Q16: Identify groups with readmission rate above 10%

SELECT
    previous_admission_group,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
GROUP BY previous_admission_group
HAVING AVG(readmission_30_days) * 100 > 10
ORDER BY Readmission_Rate DESC;


-- Q17: Find readmission rate by discharge type
-- Exclude expired patients from the comparison

SELECT
    discharge_group,
    COUNT(*) AS Total_Encounters,
    SUM(readmission_30_days) AS Readmissions,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
WHERE discharge_disposition_id NOT IN (11, 19, 20)
GROUP BY discharge_group
ORDER BY Readmission_Rate DESC;

-- Q18: Find readmission count by discharge type

SELECT
    discharge_group,
    SUM(readmission_30_days) AS Total_Readmissions
FROM patient
WHERE discharge_disposition_id NOT IN (11, 19, 20)
GROUP BY discharge_group
ORDER BY Total_Readmissions DESC;


-- Q19: Find total encounters by discharge type

SELECT
    discharge_group,
    COUNT(*) AS Total_Encounters
FROM patient
WHERE discharge_disposition_id NOT IN (11, 19, 20)
GROUP BY discharge_group
ORDER BY Total_Encounters DESC;

-- Q20: Identify discharge types with readmission rate above 10%

SELECT
    discharge_group,
    ROUND(AVG(readmission_30_days) * 100, 2) AS Readmission_Rate
FROM patient
WHERE discharge_disposition_id NOT IN (11, 19, 20)
GROUP BY discharge_group
HAVING Readmission_Rate > 10
ORDER BY Readmission_Rate DESC;