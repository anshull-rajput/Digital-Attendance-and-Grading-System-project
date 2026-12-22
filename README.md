# Digital Attendance and Grading System

A DBMS mini project implemented using **MySQL 8.0**, SQL and a local **PHP frontend (XAMPP)**. It manages attendance and grade records using a normalized relational database.

## Features
- Seven core tables: departments, faculty, students, courses, enrollments, attendance and grades.
- Primary keys, foreign keys, UNIQUE constraints and CHECK constraints.
- A trigger automatically calculates total marks, letter grade and grade point.
- Three reporting views: attendance summary, below-75% attendance alert and grade report.
- Credit-weighted SGPA calculation.
- PHP dashboard to view records, enter attendance and submit marks.

## Technology
- MySQL Community Server 8.0
- PHP 8+ with PDO MySQL
- XAMPP (Apache and MySQL)
- MySQL Workbench 8.0 or MySQL CLI
- HTML and CSS

## Project structure
```
database/schema.sql
triggers/grade_trigger.sql
data/sample_data.sql
views/reports.sql
queries/sgpa.sql
frontend/index.php
frontend/config.php
frontend/style.css
frontend/README.md
run_all.sql
```

## Database setup
1. Start MySQL Server.
2. Open MySQL Workbench or the MySQL command-line client.
3. Execute these files in order:
   1. `database/schema.sql`
   2. `triggers/grade_trigger.sql`
   3. `data/sample_data.sql`
   4. `views/reports.sql`
   5. `queries/sgpa.sql`
4. Run `SHOW TABLES;` to verify the tables.

## Run the PHP frontend with XAMPP
1. Copy the project folder into `C:\xampp\htdocs\Digital-Attendance-and-Grading-System-project`.
2. Start **Apache** and **MySQL** from the XAMPP Control Panel.
3. Open `frontend/config.php` and verify the database name and MySQL username/password. The default XAMPP configuration is host `127.0.0.1`, database `digital_attendance_grading`, user `root`, blank password.
4. Open `http://localhost/Digital-Attendance-and-Grading-System-project/frontend/` in your browser.

The frontend reads dashboard totals and reports from MySQL, inserts attendance and marks using PDO prepared statements, and relies on the database trigger to calculate grades.

## Grade scale
| Total marks | Letter grade | Grade point |
|---:|:---:|---:|
| 90–100 | A+ | 10.0 |
| 80–89.99 | A | 9.0 |
| 70–79.99 | B+ | 8.0 |
| 60–69.99 | B | 7.0 |
| 50–59.99 | C | 6.0 |
| 40–49.99 | D | 5.0 |
| Below 40 | F | 0.0 |

## Important notes
- Attendance status values are `Present`, `Absent` and `Late`.
- Present and Late count as attended classes in the attendance summary.
- Sample records are demonstration data, not verified institutional records.
- This frontend is intended for a local academic demonstration. It does not implement authentication, role-based access or CSRF protection and is not production-ready.
