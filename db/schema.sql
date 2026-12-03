-- SACCO Loan Tracker - Create Tables
-- Oracle Version - Task 3
-- Run this AFTER 01_create_pdb.sql, 02_tablespaces.sql, 03_users_roles.sql
-- You are already connected to your PDB as SACCO user

-- 1. DISTRICT
CREATE TABLE DISTRICT (
    district_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    district_name VARCHAR2(100) NOT NULL UNIQUE
);

-- 2. MEMBER
CREATE TABLE MEMBER (
    member_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_name VARCHAR2(100) NOT NULL,
    district_id NUMBER NOT NULL,
    CONSTRAINT fk_member_district FOREIGN KEY (district_id) REFERENCES DISTRICT(district_id)
);

-- 3. LOAN_TYPE
CREATE TABLE LOAN_TYPE (
    loan_type_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_type_name VARCHAR2(100) NOT NULL UNIQUE
);

-- 4. LOAN
CREATE TABLE LOAN (
    loan_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id NUMBER NOT NULL,
    application_date DATE NOT NULL,
    loan_type_id NUMBER NOT NULL,
    loan_amount NUMBER(12,2) NOT NULL CHECK (loan_amount > 0),
    interest_rate NUMBER(5,2) NOT NULL,
    status VARCHAR2(20) DEFAULT 'Pending' NOT NULL,
    CONSTRAINT fk_loan_member FOREIGN KEY (member_id) REFERENCES MEMBER(member_id),
    CONSTRAINT fk_loan_type FOREIGN KEY (loan_type_id) REFERENCES LOAN_TYPE(loan_type_id)
);

-- 5. REPAYMENT
CREATE TABLE REPAYMENT (
    repayment_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_id NUMBER NOT NULL,
    repayment_date DATE NOT NULL,
    repayment_amount NUMBER(12,2) NOT NULL CHECK (repayment_amount > 0),
    CONSTRAINT fk_repayment_loan FOREIGN KEY (loan_id) REFERENCES LOAN(loan_id)
);
