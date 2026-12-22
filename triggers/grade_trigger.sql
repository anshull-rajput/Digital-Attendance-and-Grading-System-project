USE digital_attendance_grading;

DELIMITER //
CREATE TRIGGER trg_calculate_grade
BEFORE INSERT ON grades
FOR EACH ROW
BEGIN
    SET NEW.total_marks =
        NEW.mid_sem_marks + NEW.assignment_marks + NEW.end_sem_marks;

    IF NEW.total_marks >= 90 THEN
        SET NEW.letter_grade = 'A+', NEW.grade_point = 10.0;
    ELSEIF NEW.total_marks >= 80 THEN
        SET NEW.letter_grade = 'A', NEW.grade_point = 9.0;
    ELSEIF NEW.total_marks >= 70 THEN
        SET NEW.letter_grade = 'B+', NEW.grade_point = 8.0;
    ELSEIF NEW.total_marks >= 60 THEN
        SET NEW.letter_grade = 'B', NEW.grade_point = 7.0;
    ELSEIF NEW.total_marks >= 50 THEN
        SET NEW.letter_grade = 'C', NEW.grade_point = 6.0;
    ELSEIF NEW.total_marks >= 40 THEN
        SET NEW.letter_grade = 'D', NEW.grade_point = 5.0;
    ELSE
        SET NEW.letter_grade = 'F', NEW.grade_point = 0.0;
    END IF;
END//
DELIMITER ;
