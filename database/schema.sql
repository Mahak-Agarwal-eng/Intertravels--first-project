-- Create Database
CREATE DATABASE IF NOT EXISTS intertravels_db;
USE intertravels_db;

-- Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    password VARCHAR(255) NOT NULL,
    user_type ENUM('rider', 'driver') NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Riders Table
CREATE TABLE riders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    emergency_contact_name VARCHAR(100),
    emergency_contact_number VARCHAR(15),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Drivers Table  
CREATE TABLE drivers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    license_number VARCHAR(50) NOT NULL,
    aadhar_number VARCHAR(12) NOT NULL,
    vehicle_registration VARCHAR(20) NOT NULL,
    vehicle_type VARCHAR(50) NOT NULL,
    availability VARCHAR(50) NOT NULL,
    police_verification_doc VARCHAR(255),
    vehicle_insurance_doc VARCHAR(255),
    is_approved BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Bookings Table
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rider_id INT NOT NULL,
    driver_id INT,
    pickup_location VARCHAR(255) NOT NULL,
    drop_location VARCHAR(255) NOT NULL,
    travel_date DATE NOT NULL,
    travel_time TIME NOT NULL,
    passengers INT NOT NULL,
    vehicle_preference VARCHAR(50),
    special_requirements TEXT,
    status ENUM('pending', 'accepted', 'in_progress', 'completed', 'cancelled') DEFAULT 'pending',
    fare DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (rider_id) REFERENCES users(id),
    FOREIGN KEY (driver_id) REFERENCES users(id)
);

-- Sample Data
INSERT INTO users (name, email, phone, password, user_type, is_verified) VALUES
('John Doe', 'john@example.com', '9876543210', '$2b$10$example_hash', 'rider', TRUE),
('Jane Driver', 'jane@example.com', '9876543211', '$2b$10$example_hash', 'driver', TRUE);