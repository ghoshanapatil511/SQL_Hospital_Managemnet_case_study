-- =====================================================
-- Name         : Ghoshana Nitin Patil.
-- Case Study   : Hospital Appointments & Billing
-- File         : DDL (Data Definition Language)
-- =====================================================
DROP DATABASE IF EXISTS hospital_appt_db;
CREATE DATABASE hospital_appt_db;
USE hospital_appt_db;

-- Departments of the hospital
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(50) NOT NULL UNIQUE,
    floor_no   INT NOT NULL
);

-- Doctors working in departments
CREATE TABLE doctors (
    doctor_id      INT PRIMARY KEY,
    doctor_name    VARCHAR(60) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    dept_id        INT NOT NULL,
    salary         DECIMAL(10,2) CHECK (salary > 0),
    joining_date   DATE NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Patients registered in the hospital
CREATE TABLE patients (
    patient_id    INT PRIMARY KEY,
    patient_name  VARCHAR(60) NOT NULL,
    gender        CHAR(1) CHECK (gender IN ('M','F')),
    dob           DATE NOT NULL,
    city          VARCHAR(40),
    phone         VARCHAR(15)
);

-- Appointments booked by patients with doctors
CREATE TABLE appointments (
    appt_id     INT PRIMARY KEY,
    patient_id  INT NOT NULL,
    doctor_id   INT NOT NULL,
    appt_date   DATE NOT NULL,
    status      ENUM('Scheduled','Completed','Cancelled') NOT NULL,
    diagnosis   VARCHAR(100),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES doctors(doctor_id)
);

-- Bills generated for completed appointments
CREATE TABLE bills (
    bill_id           INT PRIMARY KEY,
    appt_id           INT NOT NULL UNIQUE,
    consultation_fee  DECIMAL(8,2) NOT NULL,
    medicine_charges  DECIMAL(8,2) DEFAULT 0,
    payment_status    ENUM('Paid','Pending') NOT NULL,
    payment_mode      VARCHAR(20),
    FOREIGN KEY (appt_id) REFERENCES appointments(appt_id)
);

-- ---------- ALTER examples ----------
ALTER TABLE patients ADD COLUMN email VARCHAR(80);
ALTER TABLE patients MODIFY COLUMN phone VARCHAR(20);

-- ---------- DROP example ----------
CREATE TABLE temp_demo (id INT);
DROP TABLE temp_demo;
