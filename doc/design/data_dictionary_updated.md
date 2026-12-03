# Data Dictionary - SACCO Loan Tracker

## 1. DISTRICT
| Column | Data Type | Constraint | Description |
| --- | --- | --- | --- |
| district_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique ID for district |
| district_name | VARCHAR(100) | NOT NULL, UNIQUE | Name of district, e.g. Kigali |

## 2. MEMBER
| Column | Data Type | Constraint | Description |
| --- | --- | --- | --- |
| member_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique ID for member |
| member_name | VARCHAR(100) | NOT NULL | Full name of member |
| district_id | INT | FOREIGN KEY -> DISTRICT(district_id), NOT NULL | District where member lives |

## 3. LOAN_TYPE
| Column | Data Type | Constraint | Description |
| --- | --- | --- | --- |
| loan_type_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique ID for loan type |
| loan_type_name | VARCHAR(100) | NOT NULL, UNIQUE | Type of loan, e.g. School Fees, Business |

## 4. LOAN
| Column | Data Type | Constraint | Description |
| --- | --- | --- | --- |
| loan_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique ID for loan |
| member_id | INT | FOREIGN KEY -> MEMBER(member_id), NOT NULL | Member who took loan |
| application_date | DATE | NOT NULL | Date loan was applied |
| loan_type_id | INT | FOREIGN KEY -> LOAN_TYPE(loan_type_id), NOT NULL | Type of loan |
| loan_amount | DECIMAL(12,2) | NOT NULL, CHECK > 0 | Amount borrowed |
| interest_rate | DECIMAL(5,2) | NOT NULL | Interest rate, e.g. 10.00 |
| status | VARCHAR(20) | NOT NULL, DEFAULT 'Pending' | Status: Pending, Approved, Rejected, Paid |

## 5. REPAYMENT
| Column | Data Type | Constraint | Description |
| --- | --- | --- | --- |
| repayment_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique ID for repayment |
| loan_id | INT | FOREIGN KEY -> LOAN(loan_id), NOT NULL | Loan being repaid |
| repayment_date | DATE | NOT NULL | Date repayment was made |
| repayment_amount | DECIMAL(12,2) | NOT NULL, CHECK > 0 | Amount paid |

## Relationships
- One DISTRICT has many MEMBERs
- One MEMBER has many LOANs
- One LOAN_TYPE has many LOANs
- One LOAN has many REPAYMENTs
