# PHP frontend setup

## Requirements
- XAMPP with Apache and MySQL running
- PHP 8+ with PDO MySQL enabled
- The project's MySQL database, tables, trigger, sample data and views

## Run
1. Copy the full project folder into `C:\xampp\htdocs\Digital-Attendance-and-Grading-System-project`.
2. Start Apache and MySQL in XAMPP.
3. In MySQL Workbench, execute the SQL files in this order:
   - `database/schema.sql`
   - `triggers/grade_trigger.sql`
   - `data/sample_data.sql`
   - `views/reports.sql`
4. Open `frontend/config.php`. Default connection is host `127.0.0.1`, database `digital_attendance_grading`, username `root`, blank password. Change it if your local MySQL settings differ.
5. Visit `http://localhost/Digital-Attendance-and-Grading-System-project/frontend/`.

## Database connection
The PHP app uses PDO prepared statements to insert attendance and marks. Dashboard totals, attendance summaries, low-attendance alerts, grade reports and SGPA are read from the MySQL database/views. The grade trigger remains in MySQL and calculates grades when marks are inserted.

## Notes
This is a local college demonstration frontend, not a production system. It does not include login, role-based access, or CSRF protection. Sample attendance rows are demonstration data and must not be presented as verified institutional records.
