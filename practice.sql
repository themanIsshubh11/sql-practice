(Entire SQL code from CREATE TABLE to Foreign Key…)

 1. CREATE TABLE (Basic)

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    marks INT
);


2 INSERT DATA

INSERT INTO students (student_id, name, age, marks)
VALUES 
(1, 'Rohit', 20, 85),
(2, 'Sneha', 21, 92),
(3, 'Amit', 19, 76),
(4, 'Priya', 22, 88);

3 SELECT (Basic Fetch)

SELECT * FROM students;

SELECT name, marks FROM students;


 4. Where
SELECT * FROM students
WHERE marks > 80;


5 . UPDATE (Modify)

UPDATE students
SET marks = 90
WHERE student_id = 3;


6. DELETE (Remove)

DELETE FROM students
WHERE student_id = 4;

7. ORDER BY (Sorting)

SELECT * FROM students
ORDER BY marks DESC;


8. LIMIT (Top N)

SELECT * FROM students
ORDER BY marks DESC
LIMIT 2;

9. AGGREGATE FUNCTIONS


-- COUNT
SELECT COUNT(*) AS total_students FROM students;

-- SUM
SELECT SUM(marks) AS total_marks FROM students;

-- MIN & MAX
SELECT MIN(marks) AS lowest_marks FROM students;
SELECT MAX(marks) AS highest_marks FROM students;

-- AVG
SELECT AVG(marks) AS average_marks FROM students;

10 PRIMARY KEY Example

-- Already used in students table (student_id)


 11 . FOREIGN KEY Example


-- Parent Table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Child Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


-- Sample Insert for FK

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Marketing');

INSERT INTO employees VALUES
(101, 'Sagar', 1),
(102, 'Ritika', 2),
(103, 'Manish', 3);

