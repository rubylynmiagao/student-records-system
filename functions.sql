
CREATE OR REPLACE FUNCTION count_students_by_course(
    p_course_id UUID
)
RETURNS INTEGER
LANGUAGE SQL
STABLE
AS $$
    SELECT COUNT(*)::INTEGER
    FROM students
    WHERE course_id = p_course_id;
$$;