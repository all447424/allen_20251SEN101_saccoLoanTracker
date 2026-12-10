-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 04_f_calc_penalty.sql
-- Purpose: Calculate penalty = 5% of balance

CREATE OR REPLACE FUNCTION f_calc_penalty (
    p_balance IN loans.balance%TYPE
) RETURN NUMBER IS
    v_penalty NUMBER(12,2);
BEGIN
    IF p_balance IS NULL OR p_balance < 0 THEN
        RAISE_APPLICATION_ERROR(-20131, 'Balance cannot be negative.');
    END IF;

    v_penalty := p_balance * 0.05;
    RETURN v_penalty;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20132, 'Error calculating penalty: ' || SQLERRM);
END f_calc_penalty;
/
SHOW ERRORS;
