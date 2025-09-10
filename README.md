# clinic-database-project
"MySQL Clinic Database Project- Schema with tables, keys, relationships for patients, Doctors, Appointments, Prescriptions and Bills, "

# 🏥 Clinic Database Project

This project is a **MySQL relational database** designed to manage a clinic’s operations, including patients, doctors, staff, appointments, prescriptions, medicines, and billing.  
It was built as part of my database assignment to demonstrate use of **primary keys, foreign keys, constraints, and relationships** (one-to-one, one-to-many, and many-to-many).

---

## 📂 Files
- **clinicdb.sql** → The full schema (database + tables + constraints).

---

## 🗄️ Database Schema
### 1. Patients
- Stores patient personal details (name, DOB, gender, contact, address).

### 2. Doctors
- Stores doctor details (name, specialization, contact info).

### 3. Staff
- Stores staff details (role = Receptionist, Admin, Nurse).

### 4. Appointments
- Links patients, doctors, and staff.
- Tracks appointment date/time and status.

### 5. Medicines
- Stores medicines, stock, and price details.

### 6. Prescriptions
- Issued by doctors to patients during appointments.

### 7. Prescription_Medicines (junction table)
- Implements a **many-to-many** relationship between prescriptions and medicines.
- Includes dosage and duration.

### 8. Bills
- Linked **one-to-one** with Appointments.
- Tracks amount, payment status, and payment date.

---

## 🔑 Relationships
- **One-to-Many:**  
  - One Patient → Many Appointments  
  - One Doctor → Many Appointments  
  - One Staff → Many Appointments  

- **One-to-One:**  
  - One Appointment → One Bill  

- **Many-to-Many:**  
  - Prescriptions ↔ Medicines (via Prescription_Medicines table)  

---

## ⚙️ How to Run
1. Open MySQL or phpMyAdmin.  
2. Copy the contents of `clinicdb.sql`.  
3. Run the script to create the database and all tables.  
4. Use `SHOW TABLES;` to confirm successful setup.  

---

## 📌 Notes
- This project focuses on **schema only** (no sample data).  
- The schema enforces **NOT NULL, UNIQUE, and FOREIGN KEY constraints**.  

---

✍️ **Author:** Millicent Nabututu Makokha  
📧 [candymillie56@gmail.com](mailto:candymillie56@gmail.com)  
🔗 [LinkedIn](https://www.linkedin.com/in/millicent-makokha-96980020a)
