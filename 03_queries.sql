-- =====================================================
-- Name         : Ghoshana Nitin Patil.
-- Case Study   : Hospital Appointments & Billing
-- File         : SQL Queries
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
