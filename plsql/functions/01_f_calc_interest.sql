-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 01_f_calc_interest.sql
-- Purpose: Calculate interest = principal * rate * term / 12 / 100

CREATE OR REPLACE FUNCTION f_calc_interest (
    p_principal IN loans.principal%TYPE,
    p_rate IN loans.interest_rate%TYPE,
    p_term_months IN loans.term_months%TYPE
) RETURN NUMBER IS
    v_interest NUMBER(12,2);
BEGIN
    IF p_principal IS NULL OR p_principal <= 0 THEN
        RAISE_APPLICATION_ERROR(-20101, 'Principal must be greater than 0.');
    END IF;
    IF p_term_months IS NULL OR p_term_months <= 0 THEN
        RAISE_APPLICATION_ERROR(-20102, 'Term months must be greater than 0.');
    END IF;

    v_interest := p_principal * NVL(p_rate, 12) * p_term_months / 12 / 100;
    RETURN v_interest;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20103, 'Error calculating interest: ' || SQLERRM);
END f_calc_interest;
/
SHOW ERRORS;
