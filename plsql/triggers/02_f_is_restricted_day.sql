-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 02_f_is_restricted_day.sql
-- Purpose: Phase VI - Check if today is weekday or holiday

CREATE OR REPLACE FUNCTION f_is_restricted_day(p_date IN DATE DEFAULT SYSDATE)
RETURN VARCHAR2 IS
    v_day VARCHAR2(3);
    v_count NUMBER := 0;
BEGIN
    -- Get day name: MON, TUE, WED, THU, FRI, SAT, SUN
    v_day := TO_CHAR(p_date, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');

    -- Weekend check: SAT or SUN = NOT restricted, allowed
    IF v_day IN ('SAT', 'SUN') THEN
        RETURN 'NO';
    END IF;

    -- Weekday: check if it is a holiday
    SELECT COUNT(*) INTO v_count
    FROM holidays
    WHERE TRUNC(holiday_date) = TRUNC(p_date);

    IF v_count > 0 THEN
        RETURN 'YES - HOLIDAY';
    ELSE
        RETURN 'YES - WEEKDAY';
    END IF;
END f_is_restricted_day;
/
SHOW ERRORS;
