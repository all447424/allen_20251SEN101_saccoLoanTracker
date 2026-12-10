-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 01_p_apply_penalties_bulk.sql
-- Purpose: Apply penalties to all overdue loans using Explicit Cursor + BULK COLLECT + FORALL

CREATE OR REPLACE PROCEDURE p_apply_penalties_bulk IS
    -- Explicit Cursor: all ACTIVE loans past due date with balance > 0
    CURSOR c_overdue IS
        SELECT loan_id, balance
        FROM loans
        WHERE status = 'ACTIVE'
          AND due_date < SYSDATE
          AND balance > 0;

    TYPE t_loan_ids IS TABLE OF loans.loan_id%TYPE;
    TYPE t_balances IS TABLE OF loans.balance%TYPE;
    v_loan_ids t_loan_ids;
    v_balances t_balances;
    v_count NUMBER := 0;
BEGIN
    OPEN c_overdue;
    LOOP
        FETCH c_overdue BULK COLLECT INTO v_loan_ids, v_balances LIMIT 100;
        EXIT WHEN v_loan_ids.COUNT = 0;

        -- FORALL: insert all penalties in one go
        FORALL i IN 1..v_loan_ids.COUNT
            INSERT INTO penalties(loan_id, amount, penalty_date, reason, status)
            VALUES(v_loan_ids(i), v_balances(i) * 0.05, SYSDATE, 'Bulk penalty - overdue loan', 'UNPAID');

        v_count := v_count + v_loan_ids.COUNT;
    END LOOP;
    CLOSE c_overdue;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Bulk penalties applied to ' || v_count || ' overdue loan(s).');
EXCEPTION
    WHEN OTHERS THEN
        IF c_overdue%ISOPEN THEN CLOSE c_overdue; END IF;
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20201, 'Error in bulk penalties: ' || SQLERRM);
END p_apply_penalties_bulk;
/
SHOW ERRORS;
