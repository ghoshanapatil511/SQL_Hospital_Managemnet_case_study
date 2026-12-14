# Case Study 1: Hospital Appointments & Billing System

## 1. Introduction to the Domain
Hospital Management is the domain in which a hospital runs its daily operations: registering patients, managing doctors and departments, booking appointments and generating bills. A relational database keeps this data consistent, avoids duplication and lets the management get reports quickly.

## 2. Case Study Description & Business Requirements
A multi-specialty hospital wants to replace paper registers with a database. Requirements: (1) store departments, doctors and patients; (2) record appointments with status (Scheduled/Completed/Cancelled); (3) generate one bill per completed appointment with payment status; (4) answer reports such as doctor workload, revenue, pending dues and repeat patients.

## 3. Database Schema & Table Structure
| Table | Primary Key | Foreign Keys | Description |
|---|---|---|---|
| departments | dept_id | - | Hospital departments |
| doctors | doctor_id | dept_id -> departments | Doctor details and salary |
| patients | patient_id | - | Patient demographics |
| appointments | appt_id | patient_id -> patients, doctor_id -> doctors | Booking and status |
| bills | bill_id | appt_id -> appointments | Billing and payment |

**Relationships:** one department has many doctors; one doctor and one patient can have many appointments; one completed appointment has one bill.

## 4. DDL Commands (CREATE, ALTER, DROP)
```sql
-- =====================================================
-- Case Study 1 : Hospital Appointments & Billing
-- File         : 01_ddl.sql  (Data Definition Language)
-- Database     : MySQL 8.x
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
```

## 5. DML Commands (INSERT, UPDATE, DELETE)
```sql
-- =====================================================
-- Case Study 1 : File 02_dml.sql (Data Manipulation Language)
-- =====================================================
USE hospital_appt_db;

INSERT INTO departments VALUES
(1,'Cardiology',2),(2,'Orthopedics',1),(3,'Pediatrics',1),(4,'General Medicine',0);

INSERT INTO doctors VALUES
(101,'Dr. Anil Kulkarni','Cardiologist',1,120000,'2015-06-01'),
(102,'Dr. Sneha Joshi','Cardiologist',1,110000,'2018-03-15'),
(103,'Dr. Rahul Patil','Orthopedic Surgeon',2,100000,'2017-01-10'),
(104,'Dr. Meena Deshmukh','Pediatrician',3,90000,'2019-07-20'),
(105,'Dr. Sandeep More','General Physician',4,80000,'2020-02-01'),
(106,'Dr. Pooja Shinde','Pediatrician',3,85000,'2021-09-05');

INSERT INTO patients (patient_id,patient_name,gender,dob,city,phone) VALUES
(1,'Amit Pawar','M','1990-05-14','Pimpri','9800000001'),
(2,'Priya Kale','F','1985-11-02','Pune','9800000002'),
(3,'Rohan Jadhav','M','2015-08-21','Pimpri','9800000003'),
(4,'Sunita Bhosale','F','1972-03-30','Nashik','9800000004'),
(5,'Vikram Chavan','M','1998-12-09','Pune','9800000005'),
(6,'Neha Gaikwad','F','2018-01-17','Pimpri','9800000006'),
(7,'Ganesh Mane','M','1965-07-25','Satara','9800000007'),
(8,'Anjali Pawar','F','1993-09-12','Pune','9800000008'),
(9,'Sagar Thorat','M','1980-04-05','Pimpri','9800000009'),
(10,'Kavita Salunkhe','F','1958-10-19','Nashik','9800000010');

INSERT INTO appointments VALUES
(1001,1,101,'2026-11-02','Completed','Chest pain'),
(1002,2,102,'2026-11-03','Completed','Hypertension'),
(1003,3,104,'2026-11-03','Completed','Fever'),
(1004,4,103,'2026-11-05','Completed','Knee pain'),
(1005,5,105,'2026-11-06','Completed','Viral infection'),
(1006,6,106,'2026-11-08','Completed','Cold and cough'),
(1007,7,101,'2026-11-10','Completed','Angina'),
(1008,8,105,'2026-11-12','Cancelled',NULL),
(1009,9,103,'2026-11-14','Completed','Fracture'),
(1010,1,105,'2026-11-18','Completed','Acidity'),
(1011,2,101,'2026-11-20','Scheduled',NULL),
(1012,3,104,'2026-11-22','Completed','Fever'),
(1013,4,103,'2026-12-01','Scheduled',NULL),
(1014,5,102,'2026-12-03','Cancelled',NULL),
(1015,7,102,'2026-12-05','Scheduled',NULL);

INSERT INTO bills VALUES
(1,1001,800,1200,'Paid','UPI'),
(2,1002,800,900,'Paid','Card'),
(3,1003,500,350,'Paid','Cash'),
(4,1004,700,600,'Pending',NULL),
(5,1005,400,250,'Paid','Cash'),
(6,1006,500,300,'Paid','UPI'),
(7,1007,800,2500,'Pending',NULL),
(8,1009,700,1800,'Paid','Card'),
(9,1010,400,450,'Paid','UPI'),
(10,1012,500,200,'Pending',NULL);

-- ---------- UPDATE example ----------
UPDATE doctors SET salary = salary + 3000 WHERE doctor_id = 106;

-- ---------- DELETE example (insert a dummy row, then remove it) ----------
INSERT INTO patients (patient_id,patient_name,gender,dob,city,phone)
VALUES (99,'Test Patient','M','2000-01-01','Pune','0000000000');
DELETE FROM patients WHERE patient_id = 99;
```

## 6. SQL Questions, Solutions & Outputs

_Add your own output screenshot below each query (save images in the `screenshots/` folder)._

```sql
-- =====================================================
-- Case Study 1 : File 03_queries.sql  (10 Practical Questions)
-- =====================================================
USE hospital_appt_db;

-- Q1. Display all patients who live in Pimpri.
SELECT patient_id, patient_name, phone FROM patients WHERE city = 'Pimpri';

-- Q2. Show every doctor along with the name of his/her department.
SELECT d.doctor_name, d.specialization, dp.dept_name
FROM doctors d JOIN departments dp ON d.dept_id = dp.dept_id;

-- Q3. Count the number of appointments for each status.
SELECT status, COUNT(*) AS total_appointments FROM appointments GROUP BY status;

-- Q4. List doctors with the number of COMPLETED appointments (highest first).
SELECT d.doctor_name, COUNT(a.appt_id) AS completed_appts
FROM doctors d JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name
ORDER BY completed_appts DESC;

-- Q5. Calculate the total revenue (consultation + medicine) from PAID bills.
SELECT SUM(consultation_fee + medicine_charges) AS total_paid_revenue
FROM bills WHERE payment_status = 'Paid';

-- Q6. Find patients who have never booked an appointment.
SELECT p.patient_id, p.patient_name
FROM patients p LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.appt_id IS NULL;

-- Q7. Find the highest-paid doctor in each department.
SELECT dp.dept_name, d.doctor_name, d.salary
FROM doctors d JOIN departments dp ON d.dept_id = dp.dept_id
WHERE d.salary = (SELECT MAX(salary) FROM doctors WHERE dept_id = d.dept_id);

-- Q8. Show patients having PENDING bills along with the amount due.
SELECT p.patient_name, b.bill_id, (b.consultation_fee + b.medicine_charges) AS amount_due
FROM bills b
JOIN appointments a ON b.appt_id = a.appt_id
JOIN patients p ON a.patient_id = p.patient_id
WHERE b.payment_status = 'Pending';

-- Q9. List all upcoming SCHEDULED appointments with patient and doctor names.
SELECT a.appt_id, a.appt_date, p.patient_name, d.doctor_name
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Scheduled'
ORDER BY a.appt_date;

-- Q10. Find patients who have visited (booked) more than one appointment.
SELECT p.patient_name, COUNT(a.appt_id) AS total_visits
FROM patients p JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(a.appt_id) > 1;
```

### Output Screenshots
- **Q1:** `![Q1](screenshots/q1.png)`
- **Q2:** `![Q2](screenshots/q2.png)`
- **Q3:** `![Q3](screenshots/q3.png)`
- **Q4:** `![Q4](screenshots/q4.png)`
- **Q5:** `![Q5](screenshots/q5.png)`
- **Q6:** `![Q6](screenshots/q6.png)`
- **Q7:** `![Q7](screenshots/q7.png)`
- **Q8:** `![Q8](screenshots/q8.png)`
- **Q9:** `![Q9](screenshots/q9.png)`
- **Q10:** `![Q10](screenshots/q10.png)`

## 7. Conclusion
This case study covered table creation with constraints (PK, FK, CHECK, ENUM), data insertion, and 10 queries using JOINs, GROUP BY/HAVING, subqueries and aggregate functions. The database gives the hospital quick insight into workload, revenue and pending payments.
