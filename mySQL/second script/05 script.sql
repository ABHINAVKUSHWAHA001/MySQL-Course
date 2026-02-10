-- Database safe create
CREATE DATABASE IF NOT EXISTS school;
USE school;

-- Table safe create
CREATE TABLE IF NOT EXISTS student (
  rollno INT PRIMARY KEY,
  name VARCHAR(50),
  marks INT NOT NULL,
  grade VARCHAR(1),
  city VARCHAR(20)
);

-- Purana data hata do (taaki duplicate na aaye)
TRUNCATE TABLE student;

-- Fresh data insert
INSERT INTO student (rollno, name, marks, grade, city) VALUES 
(1, 'Abhi', 50, 'A', 'Deoria'),
(2, 'Neha', 43, 'B', 'GB'),
(3, 'Roshan', 42, 'A', 'GKP'),
(4, 'Janat', 55, 'C', 'Kushinagar'),
(5, 'Mohan', 57, 'B', 'Deoria'),
(6, 'Arthaw', 57, 'B', 'Gopalganj'); 


-- Queries
SELECT * FROM student;
SELECT name, marks FROM student;
SELECT rollno, city FROM student;
SELECT DISTINCT city FROM student;

-- Where Clause used- To define some conditions.
SELECT * FROM student WHERE marks >= 50;
SELECT * FROM student WHERE marks >= 40 AND city = 'Deoria';

-- You can use operators as like AND , OR ;
SELECT * FROM student WHERE marks >= 43 AND city = "GB";
SELECT * FROM student WHERE marks >= 50 OR city = "GB"; -- koi bhi ak condition satisfies ho gayi to execute ho jayega.

-- you can use operators (BETWEEN) - select for a given range
SELECT * FROM student WHERE marks BETWEEN 45 AND 55;

-- you can use this operators (IN) - matches any value in the list
SELECT * FROM student WHERE city IN ("Deoria", "GB");

-- there are used NOT operator - to negate the given condition 
SELECT * FROM student  WHERE city NOT IN ("Deoria", "Gopalganj");

-- (LIMIT CLAUSE)- sets an upper limit on number of (tuples)rows to be returned
SELECT * FROM student LIMIT 3;

-- (ORDER BY CLAUSE) - TO sort in ascending (ASC) or Descending order (DESC)
SELECT * FROM student ORDER BY city ASC;  -- (DESC) as like, you want to check whats you need.
SELECT * FROM student ORDER BY marks DESC;

-- (Aggregate Functions) - Aggregate function perform a calculation on a set of values, and return a single value.
-- COUNT(), MAX(), MIN(), SUM(), AVG() 
SELECT MAX(marks) FROM student; -- check min, sum, count
SELECT AVG(marks) FROM student;
SELECT COUNT(name) FROM student;

-- (GROUP BY CLAUSE) - GROUPS row that have the same values into summary rows. it collects data from multiple records and groups the result by one 
-- or more column.
SELECT city, name, count(rollno) FROM student GROUP BY city, name;