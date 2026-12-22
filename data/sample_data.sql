USE digital_attendance_grading;

INSERT INTO departments (dept_code, dept_name, hod_name) VALUES
('CSE', 'Computer Science & Engineering', 'Dr. Manoj Agrawal');

INSERT INTO faculty (faculty_name, dept_id, designation, email) VALUES
('Dr. Ankit Chakrawarti', 1, 'Associate Professor', 'ankit.chakrawarti@cdgi.edu.in'),
('Prof. Neha Sharma', 1, 'Assistant Professor', 'neha.sharma@cdgi.edu.in'),
('Prof. Rahul Verma', 1, 'Assistant Professor', 'rahul.verma@cdgi.edu.in');

INSERT INTO students (enrollment_no, full_name, dept_id, semester, section, email) VALUES
('0832CS241035', 'Anshul Rajput', 1, 5, 'A', 'anshul.rajput@cdgi.edu.in'),
('0832CS241007', 'Aashish Choudhary', 1, 5, 'A', 'aashish.choudhary@cdgi.edu.in'),
('0832CS241060', 'Daksh Patidar', 1, 5, 'A', 'daksh.patidar@cdgi.edu.in'),
('0832CS241054', 'Bhupendra Chouhan', 1, 5, 'A', 'bhupendra.chouhan@cdgi.edu.in');

INSERT INTO courses (course_code, course_name, credits, semester, dept_id, faculty_id) VALUES
('CS-501', 'Theory of Computation', 4, 5, 1, 2),
('CS-502', 'Database Management System', 4, 5, 1, 1),
('CS-503', 'Data Analytics', 3, 5, 1, 3);

INSERT INTO enrollments (student_id, course_id, academic_year) VALUES
(1,1,'2026-27'), (1,2,'2026-27'), (1,3,'2026-27'),
(2,1,'2026-27'), (2,2,'2026-27'), (2,3,'2026-27'),
(3,1,'2026-27'), (3,2,'2026-27'), (3,3,'2026-27'),
(4,1,'2026-27'), (4,2,'2026-27'), (4,3,'2026-27');

-- Demonstration attendance: 10 class meetings per course/student.
-- Student 4 intentionally has lower attendance for the defaulter view.
INSERT INTO attendance (student_id, course_id, attendance_date, status) VALUES
(1,1,'2026-11-02','Present'),(1,1,'2026-11-04','Present'),(1,1,'2026-11-06','Late'),(1,1,'2026-11-09','Present'),(1,1,'2026-11-11','Present'),(1,1,'2026-11-13','Absent'),(1,1,'2026-11-16','Present'),(1,1,'2026-11-18','Present'),(1,1,'2026-11-20','Present'),(1,1,'2026-11-23','Present'),
(1,2,'2026-11-02','Present'),(1,2,'2026-11-04','Present'),(1,2,'2026-11-06','Present'),(1,2,'2026-11-09','Present'),(1,2,'2026-11-11','Absent'),(1,2,'2026-11-13','Present'),(1,2,'2026-11-16','Present'),(1,2,'2026-11-18','Late'),(1,2,'2026-11-20','Present'),(1,2,'2026-11-23','Present'),
(1,3,'2026-11-02','Present'),(1,3,'2026-11-04','Present'),(1,3,'2026-11-06','Present'),(1,3,'2026-11-09','Absent'),(1,3,'2026-11-11','Present'),(1,3,'2026-11-13','Present'),(1,3,'2026-11-16','Present'),(1,3,'2026-11-18','Present'),(1,3,'2026-11-20','Present'),(1,3,'2026-11-23','Present'),
(2,1,'2026-11-02','Present'),(2,1,'2026-11-04','Present'),(2,1,'2026-11-06','Absent'),(2,1,'2026-11-09','Present'),(2,1,'2026-11-11','Present'),(2,1,'2026-11-13','Present'),(2,1,'2026-11-16','Present'),(2,1,'2026-11-18','Present'),(2,1,'2026-11-20','Late'),(2,1,'2026-11-23','Present'),
(2,2,'2026-11-02','Present'),(2,2,'2026-11-04','Absent'),(2,2,'2026-11-06','Present'),(2,2,'2026-11-09','Present'),(2,2,'2026-11-11','Present'),(2,2,'2026-11-13','Present'),(2,2,'2026-11-16','Present'),(2,2,'2026-11-18','Present'),(2,2,'2026-11-20','Present'),(2,2,'2026-11-23','Present'),
(2,3,'2026-11-02','Present'),(2,3,'2026-11-04','Present'),(2,3,'2026-11-06','Present'),(2,3,'2026-11-09','Present'),(2,3,'2026-11-11','Present'),(2,3,'2026-11-13','Absent'),(2,3,'2026-11-16','Present'),(2,3,'2026-11-18','Present'),(2,3,'2026-11-20','Present'),(2,3,'2026-11-23','Present'),
(3,1,'2026-11-02','Present'),(3,1,'2026-11-04','Present'),(3,1,'2026-11-06','Present'),(3,1,'2026-11-09','Present'),(3,1,'2026-11-11','Absent'),(3,1,'2026-11-13','Present'),(3,1,'2026-11-16','Present'),(3,1,'2026-11-18','Present'),(3,1,'2026-11-20','Present'),(3,1,'2026-11-23','Present'),
(3,2,'2026-11-02','Present'),(3,2,'2026-11-04','Present'),(3,2,'2026-11-06','Present'),(3,2,'2026-11-09','Absent'),(3,2,'2026-11-11','Present'),(3,2,'2026-11-13','Present'),(3,2,'2026-11-16','Present'),(3,2,'2026-11-18','Present'),(3,2,'2026-11-20','Present'),(3,2,'2026-11-23','Present'),
(3,3,'2026-11-02','Present'),(3,3,'2026-11-04','Present'),(3,3,'2026-11-06','Present'),(3,3,'2026-11-09','Present'),(3,3,'2026-11-11','Present'),(3,3,'2026-11-13','Absent'),(3,3,'2026-11-16','Present'),(3,3,'2026-11-18','Present'),(3,3,'2026-11-20','Present'),(3,3,'2026-11-23','Present'),
(4,1,'2026-11-02','Present'),(4,1,'2026-11-04','Absent'),(4,1,'2026-11-06','Absent'),(4,1,'2026-11-09','Present'),(4,1,'2026-11-11','Absent'),(4,1,'2026-11-13','Absent'),(4,1,'2026-11-16','Present'),(4,1,'2026-11-18','Absent'),(4,1,'2026-11-20','Present'),(4,1,'2026-11-23','Absent'),
(4,2,'2026-11-02','Present'),(4,2,'2026-11-04','Absent'),(4,2,'2026-11-06','Absent'),(4,2,'2026-11-09','Present'),(4,2,'2026-11-11','Absent'),(4,2,'2026-11-13','Absent'),(4,2,'2026-11-16','Present'),(4,2,'2026-11-18','Absent'),(4,2,'2026-11-20','Absent'),(4,2,'2026-11-23','Absent'),
(4,3,'2026-11-02','Present'),(4,3,'2026-11-04','Absent'),(4,3,'2026-11-06','Absent'),(4,3,'2026-11-09','Present'),(4,3,'2026-11-11','Absent'),(4,3,'2026-11-13','Absent'),(4,3,'2026-11-16','Absent'),(4,3,'2026-11-18','Absent'),(4,3,'2026-11-20','Present'),(4,3,'2026-11-23','Absent');

INSERT INTO grades (student_id, course_id, mid_sem_marks, assignment_marks, end_sem_marks) VALUES
(1,1,17,9,58), (1,2,19,10,63), (1,3,18,9,55),
(2,1,16,8,52), (2,2,18,9,57), (2,3,17,8,50),
(3,1,15,8,48), (3,2,16,9,51), (3,3,16,8,47),
(4,1,14,7,44), (4,2,17,9,54), (4,3,15,8,49);
