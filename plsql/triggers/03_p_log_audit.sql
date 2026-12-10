-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 03_p_log_audit.sql
-- Purpose: Phase VI - Log every attempt with AUTONOMOUS_TRANSACTION

CREATE OR REPLACE PROCEDURE p_log_audit(
    p_table_name IN VARCHAR2,
    p_operation IN VARCHAR2,
    p_result IN VARCHAR2,
    p_message IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO audit_log(username, table_name, operation, result, message)
    VALUES(USER, p_table_name, p_operation, p_result, p_message);
    COMMIT;
END p_log_audit;
/
SHOW ERRORS;
