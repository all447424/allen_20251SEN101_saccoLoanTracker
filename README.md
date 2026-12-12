# SACCO Loan Tracker

**Student:** GUMIRA Allen
**Student ID:** 20251SEN101
**Group:** C
**Course:** Database Systems - Phase VII Capstone
**GitHub:** https://github.com/al8447424/SACCO_Loan_Tracker
**Innovation:** Python Dashboard (Flask) connected live to Oracle PDB

---

## 1. Problem Statement & Objectives

Many SACCOs in Rwanda still track loans in Excel / paper. This causes:
- Double loans to same member
- Loans given on weekends / holidays
- No audit trail when data is changed
- Managers cannot see who is at risk

**Objective:** Build a secure Oracle database that enforces SACCO business rules automatically, audits every change, and shows live KPIs in a dashboard.

**Main objectives:**
- Enforce loan rules in PL/SQL, not in Excel
- Block illegal INSERT / UPDATE / DELETE
- Record every denied attempt in audit log
- Provide live dashboard for managers

## 2. Data Source

- **Dataset:** Synthetic SACCO data created for this project (no real customer data)
- **Source:** Created manually via SQL INSERT scripts in `database/`
- **Size:** 15 members, 20 loans, 30+ repayments, 10 holidays
- **Link:** See `data/raw/` for raw inserts and `data/clean/` for cleaned version
- **Licence:** Academic use only

## 3. Business Process

SACCO workflow:
Member joins -> Applies for loan -> System checks eligibility -> Loan approved -> Repayments recorded -> Loan closed / Default flagged

Full diagram: `docs/business_process/business_process_diagram.pdf`
ERD: `doc/design/erdd.drawio.png`
Data Dictionary: `doc/design/data_dictionary.md`

## 4. Database Design

**Tables:** MEMBERS, LOANS, REPAYMENTS, HOLIDAYS, AUDIT_LOG, USERS
**Normalization:** 1NF -> 2NF -> 3NF. No repeating groups, no partial dependency, no transitive dependency. See `doc/design/normalization.md`

**Key Rules:**
- A member cannot have 2 active loans at same time
- Loan amount must be <= 3x savings
- Repayment cannot exceed remaining balance

## 5. How to Run - Step by Step

Run in Oracle SQL Developer, connected to your PDB, IN THIS ORDER:

1. `database/phaseI_setup/01_create_pdb.sql` - Create PDB / user
2. `database/phaseII/02_create_tables.sql` - Create tables
3. `database/phaseIII/03_insert_data.sql` - Insert members, loans, repayments
4. `database/phaseIV/04_procedures.sql` - Create procedures / functions / package
5. `database/phaseV/05_triggers_security.sql` - Create triggers
6. `database/phaseVI/06_test_queries.sql` - Test queries + security tests
7. `innovation/app.py` - Run dashboard

> No passwords are stored in this repo. Use placeholders like `your_password`.

## 6. PL/SQL - Triggers, Procedures, Functions

| Object | What it does |
| :--- | :--- |
| `TRG_BLOCK_WEEKEND` | Blocks INSERT/UPDATE/DELETE on weekend / holiday |
| `TRG_AUDIT_LOG` | Writes user, date, table, operation, result to AUDIT_LOG |
| `TRG_CHECK_LOAN` | Blocks loan if member has active loan or amount > 3x savings |
| `PROC_APPROVE_LOAN` | Approves loan after all checks |
| `FUNC_REMAINING_BALANCE` | Calculates remaining balance for a loan |
| `PKG_SACCO` | Package grouping all procedures |

See `database/phaseV/` for full code.

## 7. Security

- **Rule enforcement:** Weekend/holiday INSERT blocked with clear message
- **Auditing:** Every denied attempt is still recorded in AUDIT_LOG
- **Access control:** Low-privilege user cannot DELETE / UPDATE without privilege
- **SQL Injection:** All Python queries use bind variables (`:1`, `:2`), never string concatenation. Injection attempt fails.

## 8. Innovation - Python Dashboard

**Tool:** Python 3.11 + Flask + Oracle cx_Oracle
**What it does:** Live dashboard showing total loans, active loans, overdue loans, monthly sales, expiring loans
**How to connect:** Edit `innovation/config.py` with your own PDB details, then `python app.py`
Full details: `innovation/README.md`

## 9. Data Pipeline

1. Data source - Raw SACCO data in `data/raw/`
2. Quality check - Check for duplicates, missing values, wrong dates
3. Database - Load into Oracle tables (3NF)
4. Cleaning and loading - Correct values, load with INSERT scripts
5. Business logic - Procedures, functions, package
6. Rules and security - Triggers + audit
7. Innovation - Flask dashboard reads live from PDB
8. Final results - Reports, dashboard, presentation

Diagram: `docs/pipeline/data_pipeline.png`

## 10. Challenges & Future Work

**Challenges:**
- PDB connection errors in SQL Developer - solved by checking listener and service name
- Trigger mutating table error - solved by using :NEW / :OLD correctly
- Git push failing - solved by using GitHub Web upload + Release

**Future work:**
- Add SMS alert for overdue loans using ORDS
- Add loan risk score using Python analytics
- Add role-based login for manager vs clerk

## 11. References

- Oracle Database 21c Documentation
- AUCA Database Systems - Phase I to VII Instructions
- Flask Documentation

---
*Commit to the Lord whatever you do, and He will establish your plans. - Proverbs 16:3*
