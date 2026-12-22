# Digital Attendance and Grading System

A DBMS mini project implemented using **MySQL 8.0** and SQL. It replaces manual attendance registers and spreadsheet-based gradebooks with a normalized relational database.

## Features
- Seven core tables: departments, faculty, students, courses, enrollments, attendance and grades.
- Primary keys, foreign keys, UNIQUE constraints and CHECK constraints.
- One trigger automatically calculates total marks, letter grade and grade point when a grade row is inserted.
- Three reporting views:
  - `vw_student_attendance_summary`
  - `vw_low_attendance_alert` (below 75%)
  - `vw_student_grade_report`
- Credit-weighted SGPA query.

## Technology
- MySQL Community Server 8.0
- MySQL Workbench 8.0 or MySQL CLI
- SQL (DDL, DML and DQL), views and triggers
- InnoDB storage engine

## Project structure
```
database/schema.sql       - database and seven table definitions
triggers/grade_trigger.sql - automatic grade calculation trigger
data/sample_data.sql      - sample department, faculty, student, course and academic data
views/reports.sql         - three analytical views
queries/sgpa.sql          - weighted SGPA query and useful report queries
run_all.sql               - master script (run files in the order below)
```

## Setup
1. Install and start MySQL Server 8.0.
2. Open MySQL Workbench or the MySQL command-line client.
3. Execute these files in order:
   1. `database/schema.sql`
   2. `triggers/grade_trigger.sql`
   3. `data/sample_data.sql`
   4. `views/reports.sql`
   5. `queries/sgpa.sql`
4. Run `SHOW TABLES;` to verify the seven tables.

> Run the scripts in the listed order. The sample data is for demonstration and can be replaced with institution-approved records.

## Example queries
```sql
USE digital_attendance_grading;

SELECT * FROM vw_student_attendance_summary;
SELECT * FROM vw_low_attendance_alert;
SELECT * FROM vw_student_grade_report;
```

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

## Notes
- Attendance status values are `Present`, `Absent` and `Late`.
- Present and Late count as attended classes in the attendance summary.
- A student-course-date combination cannot be entered more than once.
- Mid-semester, assignment and end-semester marks are limited to 20, 10 and 70 respectively.

## Academic context
Prepared as a CS-502 Database Management System mini project. The implementation intentionally stays in the database layer; it does not claim to be a web application.
