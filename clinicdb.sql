-- Step 1: Create the database
CREATE DATABASE ClinicDB;

-- Step 2: Select the database
USE ClinicDB;

    -- Patients Table
    CREATE TABLE Patients (
        patient_id INT AUTO_INCREMENT PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        date_of_birth DATE NOT NULL,
        gender ENUM('Male', 'Female', 'Other') NOT NULL,
        phone VARCHAR(15) UNIQUE NOT NULL,
        email VARCHAR(100) UNIQUE,
        address TEXT
    );
    
    -- Doctors Table
    CREATE TABLE Doctors (
        doctor_id INT AUTO_INCREMENT PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        specialization VARCHAR(100) NOT NULL,
        phone VARCHAR(15) UNIQUE NOT NULL,
        email VARCHAR(100) UNIQUE
    );
    
    -- Staff Table
    CREATE TABLE Staff (
        staff_id INT AUTO_INCREMENT PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        role ENUM('Receptionist','Admin','Nurse') NOT NULL,
        phone VARCHAR(15) UNIQUE,
        email VARCHAR(100) UNIQUE
    );
    
    -- Appointments Table
    CREATE TABLE Appointments (
        appointment_id INT AUTO_INCREMENT PRIMARY KEY,
        patient_id INT NOT NULL,
        doctor_id INT NOT NULL,
        staff_id INT,
        appointment_date DATETIME NOT NULL,
        status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
        FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
        FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
        FOREIGN KEY (staff_id) REFERENCES Staff(staff_id) ON DELETE SET NULL
    );
    
    -- Medicines Table
    CREATE TABLE Medicines (
        medicine_id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(100) NOT NULL UNIQUE,
        description TEXT,
        stock_quantity INT DEFAULT 0,
        price DECIMAL(10,2) NOT NULL
    );
    
    -- Prescriptions Table
    CREATE TABLE Prescriptions (
        prescription_id INT AUTO_INCREMENT PRIMARY KEY,
        appointment_id INT NOT NULL,
        doctor_id INT NOT NULL,
        patient_id INT NOT NULL,
        issue_date DATE NOT NULL,
        FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE CASCADE,
        FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
        FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE
    );
    
    -- Prescription_Medicines Table (Many-to-Many Relationship)
    CREATE TABLE Prescription_Medicines (
        prescription_id INT,
        medicine_id INT,
        dosage VARCHAR(50) NOT NULL,
        duration VARCHAR(50),
        PRIMARY KEY (prescription_id, medicine_id),
        FOREIGN KEY (prescription_id) REFERENCES Prescriptions(prescription_id) ON DELETE CASCADE,
        FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id) ON DELETE CASCADE
    );
    
    -- Bills Table (1-to-1 with Appointment)
    CREATE TABLE Bills (
        bill_id INT AUTO_INCREMENT PRIMARY KEY,
        appointment_id INT UNIQUE NOT NULL,
        amount DECIMAL(10,2) NOT NULL,
        payment_status ENUM('Paid','Unpaid','Pending') DEFAULT 'Pending',
        payment_date DATE,
        FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE CASCADE
    );
