
CREATE OR REPLACE VIEW student_records_view AS
SELECT
    students.student_id,
    students.student_no,
    students.first_name,
    students.last_name,
    students.year_level,
    students.email,
    course.course_code,
    course.course_name,
    department.department_name,
    students.updated_at
FROM students
LEFT JOIN course
    ON students.course_id = course.course_id
LEFT JOIN department
    ON course.department_id = department.department_id;