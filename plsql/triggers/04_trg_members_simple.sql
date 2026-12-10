-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 04_trg_members_simple.sql
-- Purpose: Phase VI - Simple trigger on MEMBERS

CREATE OR REPLACE TRIGGER trg_members_restrict
BEFORE INSERT OR UPDATE OR DELETE ON members
FOR EACH ROW
DECLARE
    v_check VARCHAR2(30);
BEGIN
    v_check := f_is_restricted_day(SYSDATE);

    IF v_check LIKE 'YES%' THEN
        -- Log DENIED first, then block
        IF INSERTING THEN
            p_log_audit('MEMBERS', 'INSERT', 'DENIED', 'Blocked: ' || v_check);
        ELSIF UPDATING THEN
            p_log_audit('MEMBERS', 'UPDATE', 'DENIED', 'Blocked: ' || v_check);
        ELSIF DELETING THEN
            p_log_audit('MEMBERS', 'DELETE', 'DENIED', 'Blocked: ' || v_check);
        END IF;
        RAISE_APPLICATION_ERROR(-20001, 'DML NOT ALLOWED: ' || v_check || ' - No INSERT/UPDATE/DELETE on weekdays or holidays. Try on weekend.');
    ELSE
        -- Log ALLOWED
        IF INSERTING THEN
            p_log_audit('MEMBERS', 'INSERT', 'ALLOWED', 'Allowed: Weekend');
        ELSIF UPDATING THEN
            p_log_audit('MEMBERS', 'UPDATE', 'ALLOWED', 'Allowed: Weekend');
        ELSIF DELETING THEN
            p_log_audit('MEMBERS', 'DELETE', 'ALLOWED', 'Allowed: Weekend');
        END IF;
    END IF;
END trg_members_restrict;
/
SHOW ERRORS;
