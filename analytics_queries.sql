
-- Top hospitals by admissions
SELECT hospital_id, COUNT(*) admissions
FROM admissions
GROUP BY hospital_id
ORDER BY admissions DESC;

-- Window Function Example
SELECT
 patient_id,
 admission_date,
 LAG(admission_date) OVER(
   PARTITION BY patient_id
   ORDER BY admission_date
 ) previous_admission
FROM admissions;

-- Readmission Analysis
WITH patient_visits AS (
 SELECT patient_id, COUNT(*) visits
 FROM admissions
 GROUP BY patient_id
)
SELECT * FROM patient_visits
ORDER BY visits DESC;
