-- SACCO Loan Tracker - Create Tables
-- Task 3: Matches ERD + Data Dictionary

CREATE DATABASE IF NOT EXISTS sacco_loan_tracker;
USE sacco_loan_tracker;

-- 1. DISTRICT
CREATE TABLE DISTRICT (
    district_id INT AUTO_INCREMENT PRIMARY KEY,
    district_name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. MEMBER
CREATE TABLE MEMBER (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    district_id INT NOT NULL,
    FOREIGN KEY (district_id) REFERENCES DISTRICT(district_id)
);

-- 3. LOAN_TYPE
CREATE TABLE LOAN_TYPE (
    loan_type_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_type_name VARCHAR(100) NOT NULL UNIQUE
);

-- 4. LOAN
CREATE TABLE LOAN (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    application_date DATE NOT NULL,
    loan_type_id INT NOT NULL,
    loan_amount DECIMAL(12,2) NOT NULL CHECK (loan_amount > 0),
    interest_rate DECIMAL(5,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id),
    FOREIGN KEY (loan_type_id) REFERENCES LOAN_TYPE(loan_type_id)
);

-- 5. REPAYMENT
CREATE TABLE REPAYMENT (
    repayment_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL,
    repayment_date DATE NOT NULL,
    repayment_amount DECIMAL(12,2) NOT NULL CHECK (repayment_amount > 0),
    FOREIGN KEY (loan_id) REFERENCES LOAN(loan_id)
);
