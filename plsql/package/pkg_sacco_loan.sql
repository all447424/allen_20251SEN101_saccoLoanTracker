-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: pkg_sacco_loan.sql
-- Purpose: Package grouping all loan procedures and functions

-- SPECIFICATION
CREATE OR REPLACE PACKAGE pkg_sacco_loan IS
    PROCEDURE p_register_member(p_name IN VARCHAR2, p_phone IN VARCHAR2, p_email IN VARCHAR2, p_address IN VARCHAR2);
    PROCEDURE p_disburse_loan(p_member_id IN NUMBER, p_principal IN NUMBER, p_rate IN NUMBER, p_term IN NUMBER);
    PROCEDURE p_record_repayment(p_loan_id IN NUMBER, p_amount IN NUMBER, p_method IN VARCHAR2);
    PROCEDURE p_apply_penalty(p_loan_id IN NUMBER, p_reason IN VARCHAR2);
    FUNCTION f_calc_interest(p_principal IN NUMBER, p_rate IN NUMBER, p_term_months IN NUMBER) RETURN NUMBER;
    FUNCTION f_get_loan_balance(p_loan_id IN NUMBER) RETURN NUMBER;
    FUNCTION f_check_eligibility(p_member_id IN NUMBER) RETURN VARCHAR2;
    FUNCTION f_calc_penalty(p_balance IN NUMBER) RETURN NUMBER;
END pkg_sacco_loan;
/

-- BODY
CREATE OR REPLACE PACKAGE BODY pkg_sacco_loan IS

    PROCEDURE p_register_member(p_name IN VARCHAR2, p_phone IN VARCHAR2, p_email IN VARCHAR2, p_address IN VARCHAR2) IS
    BEGIN
        INSERT INTO members(full_name, phone, email, address, status, join_date)
        VALUES(p_name, p_phone, p_email, p_address, 'ACTIVE', SYSDATE);
        COMMIT;
    END p_register_member;

    PROCEDURE p_disburse_loan(p_member_id IN NUMBER, p_principal IN NUMBER, p_rate IN NUMBER, p_term IN NUMBER) IS
        v_loan_id NUMBER;
    BEGIN
        SELECT loan_seq.NEXTVAL INTO v_loan_id FROM dual;
        INSERT INTO loans(loan_id, member_id, principal, interest_rate, term_months, balance, status, disbursement_date)
        VALUES(v_loan_id, p_member_id, p_principal, p_rate, p_term, p_principal, 'ACTIVE', SYSDATE);
        COMMIT;
    END p_disburse_loan;

    PROCEDURE p_record_repayment(p_loan_id IN NUMBER, p_amount IN NUMBER, p_method IN VARCHAR2) IS
    BEGIN
        UPDATE loans SET balance = balance - p_amount WHERE loan_id = p_loan_id;
        INSERT INTO repayments(loan_id, amount, payment_date, payment_method)
        VALUES(p_loan_id, p_amount, SYSDATE, p_method);
        COMMIT;
    END p_record_repayment;

    PROCEDURE p_apply_penalty(p_loan_id IN NUMBER, p_reason IN VARCHAR2) IS
        v_balance NUMBER;
    BEGIN
        SELECT balance INTO v_balance FROM loans WHERE loan_id = p_loan_id;
        INSERT INTO penalties(loan_id, amount, penalty_date, reason, status)
        VALUES(p_loan_id, v_balance * 0.05, SYSDATE, p_reason, 'UNPAID');
        COMMIT;
    END p_apply_penalty;

    FUNCTION f_calc_interest(p_principal IN NUMBER, p_rate IN NUMBER, p_term_months IN NUMBER) RETURN NUMBER IS
    BEGIN
        RETURN p_principal * NVL(p_rate, 12) * p_term_months / 12 / 100;
    END f_calc_interest;

    FUNCTION f_get_loan_balance(p_loan_id IN NUMBER) RETURN NUMBER IS
        v_bal NUMBER;
    BEGIN
        SELECT balance INTO v_bal FROM loans WHERE loan_id = p_loan_id;
        RETURN v_bal;
    END f_get_loan_balance;

    FUNCTION f_check_eligibility(p_member_id IN NUMBER) RETURN VARCHAR2 IS
        v_status VARCHAR2(20);
        v_def NUMBER;
    BEGIN
        SELECT status INTO v_status FROM members WHERE member_id = p_member_id;
        IF v_status <> 'ACTIVE' THEN RETURN 'NO'; END IF;
        SELECT COUNT(*) INTO v_def FROM loans WHERE member_id = p_member_id AND status = 'DEFAULTED';
        IF v_def > 0 THEN RETURN 'NO'; ELSE RETURN 'YES'; END IF;
    END f_check_eligibility;

    FUNCTION f_calc_penalty(p_balance IN NUMBER) RETURN NUMBER IS
    BEGIN
        RETURN p_balance * 0.05;
    END f_calc_penalty;

END pkg_sacco_loan;
/
SHOW ERRORS;
