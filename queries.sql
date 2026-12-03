
-- Display all students
SELECT * FROM students;

-- Display all courses
SELECT * FROM course;

-- Display all departments
SELECT * FROM department;

-- Search student by student number
SELECT *
FROM students
WHERE student_no = 'DEMO-001';

-- Display students with their courses
SELECT
    students.student_no,
    students.first_name,
    students.last_name,
    students.year_level,
    students.email,
    course.course_name
FROM students
LEFT JOIN course
ON students.course_id = course.course_id;

-- Count total students
SELECT COUNT(*) AS total_students
FROM students;