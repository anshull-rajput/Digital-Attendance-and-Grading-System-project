USE digital_attendance_grading;

-- Credit-weighted SGPA for each student.
SELECT
    s.enrollment_no,
    s.full_name,
    SUM(c.credits) AS total_credits,
    ROUND(SUM(g.grade_point * c.credits) / NULLIF(SUM(c.credits), 0), 2) AS sgpa
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN courses c ON g.course_id = c.course_id
GROUP BY s.enrollment_no, s.full_name
ORDER BY sgpa DESC;

-- Attendance summary.
SELECT * FROM vw_student_attendance_summary
ORDER BY attendance_pct ASC;

-- Students below the 75% attendance threshold.
SELECT * FROM vw_low_attendance_alert
ORDER BY attendance_pct ASC;

-- Complete grade report.
SELECT * FROM vw_student_grade_report
ORDER BY enrollment_no, course_code;

-- Inspect database structure.
SHOW TABLES;
DESCRIBE attendance;
DESCRIBE grades;
