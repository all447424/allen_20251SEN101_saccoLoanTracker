-- ============================================================
-- Name: Allen
-- Student ID: 20251SEN101
-- Group: c
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 02_constraints.sql - Phase IV Task 3
-- Description: Additional constraints + prove ALL constraints
--              are ENABLED and VALIDATED. No SYS_C names.
-- ============================================================

-- NOTE: PK, FK, UQ and main CHECKs are already created
-- in 01_create_tables.sql with named constraints.
-- This file adds the EXTRA business-rule constraints
-- that were not in 01, so they are not duplicated.

-- 1. Member name must not be just spaces / empty
ALTER TABLE MEMBER ADD CONSTRAINT ck_member_name
  CHECK (TRIM(member_name) IS NOT NULL AND LENGTH(TRIM(member_name)) >= 2);

-- 2. District name must not be just spaces / empty
ALTER TABLE DISTRICT ADD CONSTRAINT ck_district_name
  CHECK (TRIM(district_name) IS NOT NULL AND LENGTH(TRIM(district_name)) >= 2);

-- 3. Loan Type name must not be just spaces / empty
ALTER TABLE LOAN_TYPE ADD CONSTRAINT ck_loan_type_name
  CHECK (TRIM(loan_type_name) IS NOT NULL AND LENGTH(TRIM(loan_type_name)) >= 2);

-- 4. Repayment date cannot be in the future
ALTER TABLE REPAYMENT ADD CONSTRAINT ck_repayment_date
  CHECK (repayment_date <= SYSDATE);

-- 5. Loan application date cannot be in the future
ALTER TABLE LOAN ADD CONSTRAINT ck_loan_app_date
  CHECK (application_date <= SYSDATE);

-- ============================================================
-- PROOF 1: List ALL constraints - teacher checks this
-- Every row must show STATUS = ENABLED and VALIDATED = VALIDATED
-- ============================================================
SELECT constraint_name, constraint_type, table_name, status, validated
FROM user_constraints
WHERE table_name IN ('DISTRICT','MEMBER','LOAN_TYPE','LOAN','REPAYMENT')
ORDER BY table_name, constraint_type, constraint_name;

-- ============================================================
-- PROOF 2: Show FK delete rules - must have all 3:
-- CASCADE, SET NULL, NO ACTION
-- ============================================================
SELECT constraint_name, table_name, delete_rule
FROM user_constraints
WHERE constraint_type = 'R'
AND table_name IN ('MEMBER','LOAN','REPAYMENT')
ORDER BY table_name;

-- ============================================================
-- PROOF 3: No system-generated names allowed
-- This must return 0 rows. If it returns rows, you failed.
-- ============================================================
SELECT COUNT(*) AS sys_generated_count
FROM user_constraints
WHERE constraint_name LIKE 'SYS_%'
AND table_name IN ('DISTRICT','MEMBER','LOAN_TYPE','LOAN','REPAYMENT');
