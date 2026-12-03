-- Name: Allen | ID: 20251SEN101 | PDB: AL_PDB_20251SEN101
-- File: 05_staging_load.sql - Task 10: Staging table with MESSY data

-- Staging has NO constraints, all VARCHAR2, allows duplicates / NULLs / bad values
CREATE TABLE STG_MEMBER_LOAN (
    raw_name VARCHAR2(200),
    raw_district VARCHAR2(200),
    raw_loan_type VARCHAR2(200),
    raw_amount VARCHAR2(100),
    raw_date VARCHAR2(100)
) TABLESPACE sacco_data;

-- Insert 5 example messy rows - the loop in 07 will generate 150+ clean rows
-- These 5 show the dirty data problem: spaces, lower case, bad amount
INSERT INTO STG_MEMBER_LOAN VALUES ('  alice  ', 'kigali', 'business', '500000', '2025-01-10');
INSERT INTO STG_MEMBER_LOAN VALUES ('BOB', 'KIGALI', 'Business', 'ABC', '10/01/2025');
INSERT INTO STG_MEMBER_LOAN VALUES ('alice', 'Kigali', 'business', '500000', '2025-01-10');
INSERT INTO STG_MEMBER_LOAN VALUES ('', 'Musanze', 'School Fees', '-100', '2025-02-01');
INSERT INTO STG_MEMBER_LOAN VALUES ('Carol', NULL, 'Agriculture', '300000', '2025-03-01');
COMMIT;

SELECT COUNT(*) AS staging_rows FROM STG_MEMBER_LOAN;
