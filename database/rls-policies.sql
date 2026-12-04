
ALTER TABLE department ENABLE ROW LEVEL SECURITY;
ALTER TABLE course ENABLE ROW LEVEL SECURITY;
ALTER TABLE students ENABLE ROW LEVEL SECURITY;

-- Department policies
CREATE POLICY "Authenticated users can view departments"
ON department
FOR SELECT
TO authenticated
USING (true);

-- Course policies
CREATE POLICY "Authenticated users can view courses"
ON course
FOR SELECT
TO authenticated
USING (true);

-- Student policies
CREATE POLICY "Authenticated users can view students"
ON students
FOR SELECT
TO authenticated
USING (true);

CREATE POLICY "Authenticated users can insert students"
ON students
FOR INSERT
TO authenticated
WITH CHECK (true);

CREATE POLICY "Authenticated users can update students"
ON students
FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

CREATE POLICY "Authenticated users can delete students"
ON students
FOR DELETE
TO authenticated
USING (true);