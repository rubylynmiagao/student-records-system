
CREATE OR REPLACE FUNCTION update_student_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS update_student_timestamp_trigger
ON students;

CREATE TRIGGER update_student_timestamp_trigger
BEFORE UPDATE ON students
FOR EACH ROW
EXECUTE FUNCTION update_student_timestamp();