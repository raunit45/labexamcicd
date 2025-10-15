-- Hospital Management System Database Initialization
-- This script runs when the MySQL container starts for the first time

-- Create the hospital database if it doesn't exist
CREATE DATABASE IF NOT EXISTS hospital;

-- Use the hospital database
USE hospital;

-- Create a dedicated user for the application
CREATE USER IF NOT EXISTS 'hospital_user'@'%' IDENTIFIED BY 'hospital_password';

-- Grant all privileges on the hospital database to the user
GRANT ALL PRIVILEGES ON hospital.* TO 'hospital_user'@'%';

-- Flush privileges to ensure they take effect
FLUSH PRIVILEGES;

-- The users table will be created automatically by Hibernate
-- when the Spring Boot application starts
