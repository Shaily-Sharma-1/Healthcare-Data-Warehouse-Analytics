
CREATE DATABASE IF NOT EXISTS healthcare_analytics;
USE healthcare_analytics;

CREATE TABLE patients(
 patient_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(50),
 last_name VARCHAR(50),
 gender ENUM('Male','Female'),
 dob DATE,
 blood_group VARCHAR(5),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hospitals(
 hospital_id INT AUTO_INCREMENT PRIMARY KEY,
 hospital_name VARCHAR(100),
 city VARCHAR(100)
);

CREATE TABLE doctors(
 doctor_id INT AUTO_INCREMENT PRIMARY KEY,
 doctor_name VARCHAR(100),
 specialty VARCHAR(100),
 hospital_id INT,
 FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id)
);

CREATE TABLE admissions(
 admission_id BIGINT AUTO_INCREMENT PRIMARY KEY,
 patient_id INT,
 hospital_id INT,
 doctor_id INT,
 admission_date DATE,
 discharge_date DATE,
 total_cost DECIMAL(12,2),
 FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
 FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id),
 FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE diagnoses(
 diagnosis_id BIGINT AUTO_INCREMENT PRIMARY KEY,
 admission_id BIGINT,
 diagnosis_name VARCHAR(150),
 severity_score INT,
 FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

CREATE TABLE audit_log(
 audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,
 table_name VARCHAR(50),
 record_id BIGINT,
 action_type VARCHAR(20),
 action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
