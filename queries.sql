-- =====================================================
-- Useful Queries for Hospital Patient Tracker
-- =====================================================
USE hospital_patient_tracker;

-- 1. All upcoming (scheduled) appointments
SELECT p.patient_name, d.doctor_name, a.appointment_date, a.appointment_time
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Scheduled';

-- 2. Total revenue collected (paid bills)
SELECT SUM(total_amount) AS total_revenue
FROM billing
WHERE payment_status = 'Paid';

-- 3. Unpaid bills report
SELECT p.patient_name, b.total_amount, b.bill_date
FROM billing b
JOIN appointments a ON b.appointment_id = a.appointment_id
JOIN patients p ON a.patient_id = p.patient_id
WHERE b.payment_status = 'Unpaid';

-- 4. Number of patients handled by each doctor
SELECT d.doctor_name, COUNT(a.appointment_id) AS total_patients_seen
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name
ORDER BY total_patients_seen DESC;

-- 5. Department-wise appointment count
SELECT dept.department_name, COUNT(a.appointment_id) AS total_appointments
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN departments dept ON d.department_id = dept.department_id
GROUP BY dept.department_name;

-- 6. Patient's full visit history
SELECT p.patient_name, a.appointment_date, d.doctor_name, a.diagnosis
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_name = 'Kavya Sundar'
ORDER BY a.appointment_date;

-- 7. Patients grouped by age (calculated from date_of_birth)
SELECT patient_name,
       TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age
FROM patients
ORDER BY age DESC;

-- 8. View: doctor-wise total earnings
CREATE VIEW doctor_earnings AS
SELECT d.doctor_name, SUM(b.total_amount) AS total_earnings
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY d.doctor_name;

SELECT * FROM doctor_earnings;
