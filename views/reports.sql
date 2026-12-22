USE digital_attendance_grading;

CREATE OR REPLACE VIEW vw_student_attendance_summary AS
SELECT
    s.enrollment_no,
    s.full_name,
    c.course_code,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) AS attended_classes,
    ROUND(
        SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0
        / NULLIF(COUNT(a.attendance_id), 0), 2
    ) AS attendance_pct
FROM attendance a
JOIN students s ON a.student_id = s.student_id
JOIN courses c ON a.course_id = c.course_id
GROUP BY s.enrollment_no, s.full_name, c.course_code;

CREATE OR REPLACE VIEW vw_low_attendance_alert AS
SELECT *
FROM vw_student_attendance_summary
WHERE attendance_pct < 75.00;

CREATE OR REPLACE VIEW vw_student_grade_report AS
SELECT
    s.enrollment_no,
    s.full_name,
    c.course_code,
    g.mid_sem_marks,
    g.assignment_marks,
    g.end_sem_marks,
    g.total_marks,
    g.letter_grade,
    g.grade_point
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN courses c ON g.course_id = c.course_id;
