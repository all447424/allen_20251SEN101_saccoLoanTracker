# Innovation - SACCO Loan Tracker Dashboard
Tool: Python 3.11 + Flask + cx_Oracle
Student: GUMIRA Allen | 20251SEN101 | Group C

What it does: Shows 15 members, 20 loans, 12 active, 3 overdue.
It tries to connect live to Oracle PDB. If PDB is offline, it shows DEMO MODE with sample data so it never crashes.

How to run:
pip install flask cx_Oracle
python innovation/app.py
Open http://localhost:5000

Security: Uses bind variables only. No real password in repo.
Screenshot: ../screenshots/dashboard.png
