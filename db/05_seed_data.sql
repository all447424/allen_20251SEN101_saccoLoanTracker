-- SACCO Loan Tracker - Sample Data
-- Task 4: Insert Data - Oracle Version
-- Run this AFTER schema.sql

-- 1. DISTRICT (3 rows)
INSERT INTO DISTRICT (district_name) VALUES ('Kigali');
INSERT INTO DISTRICT (district_name) VALUES ('Musanze');
INSERT INTO DISTRICT (district_name) VALUES ('Huye');

-- 2. MEMBER (4 rows)
-- Kigali = 1, Musanze = 2, Huye = 3
INSERT INTO MEMBER (member_name, district_id) VALUES ('Allen Ishimwe', 1);
INSERT INTO MEMBER (member_name, district_id) VALUES ('Aline Uwase', 1);
INSERT INTO MEMBER (member_name, district_id) VALUES ('Eric Nkurunziza', 2);
INSERT INTO MEMBER (member_name, district_id) VALUES ('Grace Mukamana', 3);

-- 3. LOAN_TYPE (3 rows)
INSERT INTO LOAN_TYPE (loan_type_name) VALUES ('School Fees');
INSERT INTO LOAN_TYPE (loan_type_name) VALUES ('Business');
INSERT INTO LOAN_TYPE (loan_type_name) VALUES ('Agriculture');

-- 4. LOAN (4 rows)
-- Member 1 = Allen, 2 = Aline, 3 = Eric, 4 = Grace
-- Loan Type 1 = School Fees, 2 = Business, 3 = Agriculture
INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
VALUES (1, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 1, 500000, 10, 'Approved');

INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
VALUES (2, TO_DATE('2025-02-15', 'YYYY-MM-DD'), 2, 1000000, 12, 'Approved');

INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
VALUES (3, TO_DATE('2025-03-05', 'YYYY-MM-DD'), 3, 750000, 10, 'Pending');

INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
VALUES (4, TO_DATE('2025-03-20', 'YYYY-MM-DD'), 2, 2000000, 12, 'Approved');

-- 5. REPAYMENT (4 rows)
-- Loan 1, 2, 4 have repayments. Loan 3 is still Pending, so no repayment yet.
INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
VALUES (1, TO_DATE('2025-02-10', 'YYYY-MM-DD'), 100000);

INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
VALUES (1, TO_DATE('2025-03-10', 'YYYY-MM-DD'), 100000);

INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
VALUES (2, TO_DATE('2025-03-15', 'YYYY-MM-DD'), 200000);

INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
VALUES (4, TO_DATE('2025-04-20', 'YYYY-MM-DD'), 500000);

COMMIT;
