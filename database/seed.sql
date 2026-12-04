
INSERT INTO department (department_name)
VALUES
    ('College of Information and Communications Technology'),
    ('College of Education')
ON CONFLICT (department_name) DO NOTHING;

INSERT INTO course (course_code, course_name, department_id)
SELECT
    'DEMO-BSIT',
    'Bachelor of Science in Information Technology',
    department_id
FROM department
WHERE department_name =
    'College of Information and Communications Technology'
ON CONFLICT (course_code) DO NOTHING;

INSERT INTO students (
    student_no,
    first_name,
    last_name,
    year_level,
    email,
    course_id
)
SELECT
    'DEMO-001',
    'Ben',
    'Example',
    2,
    'ben.example@example.com',
    course_id
FROM course
WHERE course_code = 'DEMO-BSIT'
ON CONFLICT (student_no) DO NOTHING;