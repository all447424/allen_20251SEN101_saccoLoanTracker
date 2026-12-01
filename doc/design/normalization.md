# Normalization - Loan 101 Project

## UNF - Unnormalized Form
One table with repeating group: repayments
loan_id, application_date, member_id, member_name, member_district, loan_type, loan_amount, interest_rate, status, repayments, total_due, repayment_count, total_paid, loan_status

Example: 101, 10_01_2026, M001, Member 001, Kigali, School fees, 500000, 0.12, Approved, 15_01_2026:50000; 15_02_2026:50000, 560000, 2, 100000, PARTIAL

Problem: repayments is a repeating group, calculated fields stored.

## 1NF - First Normal Form
Remove repeating group. One row per repayment.
Key = loan_id + repayment_id

REPAYMENT: 1, 101, 15_01_2026, 50000 / 2, 101, 15_02_2026, 50000

Rule: Atomic values, no repeating groups.

## 2NF - Second Normal Form
Remove partial dependencies. Separate MEMBER and DISTRICT and LOAN_TYPE.

DISTRICT, MEMBER, LOAN_TYPE, LOAN, REPAYMENT

Rule: No partial dependency on part of a composite key.

## 3NF - Third Normal Form
Remove transitive dependencies. member_name depends on member_id, district_name depends on district_id, not on loan_id.

Rule: No transitive dependency.

## Final 3NF Tables

DISTRICT: district_id (PK), district_name -> D02, Kigali
MEMBER: member_id (PK), member_name, district_id (FK) -> M001, Member 001, D02
LOAN_TYPE: loan_type_id (PK), loan_type_name -> LT04, School fees
LOAN: loan_id (PK), member_id (FK), application_date, loan_type_id (FK), loan_amount, interest_rate, status -> 101, M001, 10_01_2026, LT04, 500000, 0.12, Approved
REPAYMENT: repayment_id (PK), loan_id (FK), repayment_date, repayment_amount -> 1, 101, 15_01_2026, 50000
