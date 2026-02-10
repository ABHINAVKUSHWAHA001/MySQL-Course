-- Database create & use
CREATE DATABASE IF NOT EXISTS college;
USE college;

-- Student table
CREATE TABLE IF NOT EXISTS student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Marks table
CREATE TABLE IF NOT EXISTS marks (
    id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (id) REFERENCES student(id)
);

-- 4️⃣ Insert data into student
INSERT INTO student (id, name, city) VALUES
(1, 'Rahul', 'Delhi'),
(2, 'Aman', 'Mumbai'),
(3, 'Neha', 'Pune'),
(4, 'Sita', 'Jaipur');

-- 5️⃣ Insert data into marks
INSERT INTO marks (id, subject, marks) VALUES
(1, 'Math', 80),
(1, 'Science', 75),
(2, 'Math', 70),
(3, 'Science', 85);


--  JOINS START HERE


-- INNER JOIN
-- Sirf matching records
SELECT student.id, student.name, marks.subject, marks.marks
FROM student
INNER JOIN marks
ON student.id = marks.id;

-- LEFT JOIN
-- Left table ke sab + matching right
SELECT student.id, student.name, marks.subject, marks.marks
FROM student
LEFT JOIN marks
ON student.id = marks.id;

-- RIGHT JOIN
-- Right table ke sab + matching left
SELECT student.id, student.name, marks.subject, marks.marks
FROM student
RIGHT JOIN marks
ON student.id = marks.id;

-- FULL JOIN (MySQL workaround)
SELECT student.id, student.name, marks.subject, marks.marks
FROM student
LEFT JOIN marks ON student.id = marks.id
UNION
SELECT student.id, student.name, marks.subject, marks.marks
FROM student
RIGHT JOIN marks ON student.id = marks.id;

-- Students jinke marks nahi hain
SELECT student.id, student.name
FROM student
LEFT JOIN marks
ON student.id = marks.id
WHERE marks.id IS NULL;
