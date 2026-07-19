-- =====================================================
-- Sample Data for Hospital Patient Tracker
-- =====================================================
USE hospital_patient_tracker;

INSERT INTO departments (department_name) VALUES
('Cardiology'), ('Orthopedics'), ('General Medicine'), ('Pediatrics'), ('Dermatology');

INSERT INTO doctors (doctor_name, department_id, phone, consultation_fee) VALUES
('Dr. Anitha Krishnan', 1, '9123456780', 700.00),
('Dr. Ramesh Iyer', 2, '9123456781', 600.00),
('Dr. Farah Sheikh', 3, '9123456782', 400.00),
('Dr. Vivek Nair', 4, '9123456783', 500.00);

INSERT INTO patients (patient_name, gender, date_of_birth, phone, address, registration_date) VALUES
('Kavya Sundar', 'Female', '1995-04-12', '9988776655', 'Chennai', '2025-01-15'),
('Rahul Verma', 'Male', '1988-11-02', '9988776656', 'Bengaluru', '2025-02-20'),
('Sneha Iyer', 'Female', '2001-07-25', '9988776657', 'Madurai', '2025-03-10'),
('Arjun Das', 'Male', '1975-09-18', '9988776658', 'Coimbatore', '2025-04-05');

INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, status, diagnosis) VALUES
(1, 1, '2025-06-01', '10:00:00', 'Completed', 'Mild hypertension'),
(2, 2, '2025-06-03', '11:30:00', 'Completed', 'Fractured wrist'),
(3, 3, '2025-06-05', '09:15:00', 'Completed', 'Seasonal flu'),
(4, 1, '2025-06-10', '14:00:00', 'Scheduled', NULL);

INSERT INTO billing (appointment_id, consultation_fee, medicine_charges, other_charges, total_amount, payment_status) VALUES
(1, 700.00, 250.00, 0, 950.00, 'Paid'),
(2, 600.00, 500.00, 300.00, 1400.00, 'Paid'),
(3, 400.00, 150.00, 0, 550.00, 'Unpaid');
