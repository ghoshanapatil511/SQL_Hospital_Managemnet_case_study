-- =====================================================
-- Case Study  :File 02_dml.sql (Data Manipulation Language)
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
