-- =====================================================
-- Project: Hospital Patient Tracker
-- Description: Schema for patients, doctors, appointments,
--              and billing
-- =====================================================

DROP DATABASE IF EXISTS hospital_patient_tracker;
CREATE DATABASE hospital_patient_tracker;
USE hospital_patient_tracker;

-- ---------------------------------------------------
-- Table: departments
-- ---------------------------------------------------
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

-- ---------------------------------------------------
-- Table: doctors
-- ---------------------------------------------------
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT,
    phone VARCHAR(15),
    consultation_fee DECIMAL(8,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- ---------------------------------------------------
-- Table: patients
-- ---------------------------------------------------
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    phone VARCHAR(15),
    address VARCHAR(200),
    registration_date DATE DEFAULT (CURRENT_DATE)
);

-- ---------------------------------------------------
-- Table: appointments
-- ---------------------------------------------------
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    diagnosis VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- ---------------------------------------------------
-- Table: billing
-- ---------------------------------------------------
CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    bill_date DATE DEFAULT (CURRENT_DATE),
    consultation_fee DECIMAL(8,2),
    medicine_charges DECIMAL(8,2) DEFAULT 0,
    other_charges DECIMAL(8,2) DEFAULT 0,
    total_amount DECIMAL(8,2),
    payment_status VARCHAR(20) DEFAULT 'Unpaid',
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
