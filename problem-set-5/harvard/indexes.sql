-- Q1 and Q6: Find enrollments by student ID.
CREATE INDEX IF NOT EXISTS enrollments_by_student_id
ON enrollments(student_id);


-- Q2 and Q3: Find enrollments by course ID.
CREATE INDEX IF NOT EXISTS enrollments_by_course_id
ON enrollments(course_id);


-- Q2: Locate courses by department, number, and semester.
CREATE INDEX IF NOT EXISTS courses_by_department_number_semester
ON courses(department, number, semester);


-- Q3, Q4, Q5, and Q7: Search courses by semester
-- and support title lookups and prefix searches.
DROP INDEX IF EXISTS courses_by_semester;

CREATE INDEX IF NOT EXISTS courses_by_semester_title
ON courses(semester, title COLLATE NOCASE);


-- Q5 and Q6: Find requirements associated with courses.
CREATE INDEX IF NOT EXISTS satisfies_by_course_id
ON satisfies(course_id);