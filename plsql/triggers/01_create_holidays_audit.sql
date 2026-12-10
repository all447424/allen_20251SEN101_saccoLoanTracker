-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 01_create_holidays_audit.sql
-- Purpose: Phase VI - HOLIDAYS and AUDIT_LOG tables

CREATE TABLE holidays (
    holiday_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    holiday_date DATE NOT NULL UNIQUE,
    holiday_name VARCHAR2(100) NOT NULL
);

CREATE TABLE audit_log (
    log_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR2(50),
    action_date DATE DEFAULT SYSDATE,
    table_name VARCHAR2(50),
    operation VARCHAR2(10),
    result VARCHAR2(10),
    message VARCHAR2(300)
);

-- Sample holidays - add one in the future so we can test
INSERT INTO holidays(holiday_date, holiday_name) VALUES (TO_DATE('2026-12-25','YYYY-MM-DD'), 'Christmas Day');
INSERT INTO holidays(holiday_date, holiday_name) VALUES (TO_DATE('2027-01-01','YYYY-MM-DD'), 'New Year Day');
INSERT INTO holidays(holiday_date, holiday_name) VALUES (TO_DATE('2026-12-10','YYYY-MM-DD'), 'Test Holiday - Today');
COMMIT;

SELECT * FROM holidays;
SELECT * FROM audit_log;
