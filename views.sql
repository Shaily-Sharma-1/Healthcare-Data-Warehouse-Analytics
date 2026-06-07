
CREATE OR REPLACE VIEW vw_hospital_kpis AS
SELECT
 h.hospital_name,
 COUNT(a.admission_id) total_admissions,
 ROUND(AVG(a.total_cost),2) avg_cost
FROM hospitals h
LEFT JOIN admissions a
ON h.hospital_id=a.hospital_id
GROUP BY h.hospital_id,h.hospital_name;
