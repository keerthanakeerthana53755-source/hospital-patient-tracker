# 🏥 Hospital Patient Tracker

| Field | Details |
|---|---|
| **Intern ID** | *(fill in your Intern ID here)* |
| **Full Name** | *(fill in your name here)* |
| **No. of Weeks** | *(fill in duration, e.g. 4 weeks)* |
| **Project Name** | Hospital Patient Tracker |
| **Project Scope** | Design a database to manage hospital operations covering patient registration, doctor records, appointment scheduling, diagnosis tracking, and billing/payment status reporting. |

## 📌 Project Overview
This project models a **Hospital Patient Tracking System** using MySQL. It handles:
- Patient registration and records
- Doctor and department information
- Appointment scheduling with diagnosis notes
- Billing generation with payment status tracking

## 🗂️ Database Design
**Tables:**
1. `departments` – hospital departments
2. `doctors` – doctor details with consultation fee
3. `patients` – patient records
4. `appointments` – appointment scheduling & diagnosis
5. `billing` – billing and payment status

**Relationships:**
- `doctors.department_id` → `departments.department_id`
- `appointments.patient_id` → `patients.patient_id`
- `appointments.doctor_id` → `doctors.doctor_id`
- `billing.appointment_id` → `appointments.appointment_id`

## ⚙️ Features Implemented
- ✅ Normalized schema across 5 related tables
- ✅ Age calculation using `TIMESTAMPDIFF`
- ✅ View (`doctor_earnings`) summarizing doctor-wise revenue
- ✅ Reporting queries: unpaid bills, department-wise appointments, patient visit history

## 📁 Files in this Repository
| File | Description |
|---|---|
| `schema.sql` | Database & table creation script |
| `sample_data.sql` | Sample/dummy data for testing |
| `queries.sql` | Analysis queries and view definitions |
| `screenshots/` | Output screenshots of query results |

## 🚀 How to Run
1. Install MySQL (or use MySQL Workbench / phpMyAdmin / XAMPP).
2. Run `schema.sql` to create the database and tables.
3. Run `sample_data.sql` to insert sample records.
4. Run `queries.sql` to create the view and test reporting queries.

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < queries.sql
```

## 📊 Sample Outputs
*(Add screenshots of query results here in the `screenshots/` folder and reference them below)*

Example: `screenshots/unpaid_bills.png`, `screenshots/doctor_earnings.png`

## 🛠️ Tech Stack
- **Database:** MySQL 8.0
- **Tools:** MySQL Workbench / Command Line

## 📄 Documentation
This project was built as part of a technical internship. It demonstrates relational design for healthcare data, date/time functions, joins across multiple tables, and billing/revenue reporting.
