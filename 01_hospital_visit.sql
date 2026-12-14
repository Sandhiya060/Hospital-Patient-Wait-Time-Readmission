CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

DROP TABLE IF EXISTS patient_visits;

CREATE TABLE patient_visits (
    patient_id VARCHAR(20),
    age INT NULL,
    gender VARCHAR(20),
    department VARCHAR(50),
    doctor_id VARCHAR(20),
    visit_date VARCHAR(20),
    checkin_time VARCHAR(20),
    wait_time_mins INT NULL,
    length_of_stay_days INT NULL,
    treatment_cost DECIMAL(12,2) NULL,
    insurance_type VARCHAR(30),
    discharge_status VARCHAR(30),
    readmitted_30d VARCHAR(10),
    satisfaction_score INT NULL,
    age_group VARCHAR(20),
    wait_time_bucket VARCHAR(20)
);
SELECT COUNT(*) AS total_rows FROM patient_visits;
select * from patient_visits;

-- balance sqL file 15
