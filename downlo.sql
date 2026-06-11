CREATE TABLE assignment1.departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_prof_id INTEGER,
    building VARCHAR(10)
);

CREATE TABLE assignment1.professors (
    prof_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INTEGER REFERENCES assignment1.departments(dept_id),
    hire_date DATE
);

CREATE TABLE assignment1.courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    dept_id INTEGER REFERENCES assignment1.departments(dept_id),
    prof_id INTEGER REFERENCES assignment1.professors(prof_id),
    credits INTEGER CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE assignment1.students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    enrollment_year INTEGER CHECK (enrollment_year BETWEEN 2015 AND 2026),
    gpa NUMERIC(3,2) CHECK (gpa BETWEEN 0.00 AND 4.00)
);

CREATE TABLE assignment1.enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES assignment1.students(student_id),
    course_id INTEGER REFERENCES assignment1.courses(course_id),
    semester VARCHAR(20),
    grade VARCHAR(5)
);


COPY assignment1.departments(dept_id, dept_name, head_prof_id, building)
FROM 'D:/Code/SQL/kse/ass1/departments.csv'
DELIMITER ',' CSV HEADER;

COPY assignment1.professors(prof_id, first_name, last_name, dept_id, hire_date)
FROM 'D:/Code/SQL/kse/ass1/professors.csv'
DELIMITER ',' CSV HEADER;

COPY assignment1.courses(course_id, course_name, dept_id, prof_id, credits)
FROM 'D:/Code/SQL/kse/ass1/courses.csv'
DELIMITER ',' CSV HEADER;

COPY assignment1.students(student_id, first_name, last_name, enrollment_year, gpa)
FROM 'D:/Code/SQL/kse/ass1/students.csv'
DELIMITER ',' CSV HEADER;

COPY assignment1.enrollments(enrollment_id, student_id, course_id, semester, grade)
FROM 'D:/Code/SQL/kse/ass1/enrollments.csv'
DELIMITER ',' CSV HEADER;


SELECT * FROM assignment1.departments;
SELECT * FROM assignment1.professors;
SELECT * FROM assignment1.courses;
SELECT * FROM assignment1.students;
SELECT * FROM assignment1.enrollments;