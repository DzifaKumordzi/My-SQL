-- create a database
CREATE DATABASE Individual_assignment;

-- viewing both tables--
SELECT*
FROM diagnosis_information;

SELECT*
FROM patient_information; 

-- List all patients diagnosed with 'Cancer' sorted by treatment_cost (highest first) --
SELECT*
FROM diagnosis_information
WHERE diagnosis = "cancer"
ORDER BY treatment_cost DESC;

--  Get the count of diagnoses per department --
SELECT department, COUNT(diagnosis) AS diagnosis_count
FROM diagnosis_information
GROUP BY department;

--  Find departments where the average treatment_cost is greater than 3000 --
SELECT department,ROUND(AVG(treatment_cost),0) AS AVG_treatment_cost
FROM diagnosis_information
GROUP BY department;

-- 3B--
SELECT department,ROUND(AVG(treatment_cost),0) AS AVG_treatment_cost
FROM diagnosis_information
GROUP BY department
HAVING ROUND(AVG(treatment_cost),0) >3000;

-- Show patients who have had more than 3 diagnoses --
SELECT patient_id, COUNT(*) AS diagnosis_count
FROM diagnosis_information
GROUP BY patient_id
HAVING COUNT(*) > 3;

-- Retrieve patients whose patient_id exists in the diagnosis table for the 'Neurology' department --
SELECT D.patient_id, D.diagnosis, D.department
FROM diagnosis_information AS D
JOIN patient_information AS P ON D.patient_id = P.patient_id
WHERE department = 'Neurology';


-- Create a column that categorizes treatment_cost as 'Low' (<1000), 'Medium' (1000–3000), or 'High' (>3000) --
SELECT *,
	case
		WHEN treatment_cost < 1000 THEN 'LOW'
        WHEN treatment_cost BETWEEN 1000 AND 3000 THEN 'MEDIUM'
        WHEN treatment_cost > 3000 THEN 'HIGH'
	END AS treatment_categories
FROM diagnosis_information;

-- List patient names and their most recent diagnosis.
SELECT P.first_name AS Patient_first_name,P.last_name AS Patient_last_name ,D.diagnosis_date AS Recent_Date ,D.diagnosis
FROM patient_information AS P
JOIN diagnosis_information AS D ON P.patient_id = D.patient_id
ORDER BY Recent_Date DESC;

-- Find the average cost of treatment per severity level--
SELECT severity, ROUND(AVG(treatment_cost),0) AS avg_treatment_cost
FROM diagnosis_information
GROUP BY severity;

-- Get a list of all patients and include a column showing how many times they've been diagnosed --
SELECT P.patient_id, P.first_name,P.last_name, COUNT(D.diagnosis_id) AS diagnosis_count
FROM patient_information AS P
LEFT JOIN diagnosis_information AS D ON P.patient_id = D.patient_id
GROUP BY P.patient_id, P.first_name, P.last_name;

--  List all patients who have never been diagnosed--
SELECT P.patient_id, P.first_name, P.last_name
FROM patient_information AS P
LEFT JOIN diagnosis_information AS D ON P.patient_id = D.patient_id
WHERE D.diagnosis IS NULL;







 

