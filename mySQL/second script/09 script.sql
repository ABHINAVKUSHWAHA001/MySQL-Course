-- ( SUBQUERY )- a subquery or inner query or a Nested query is a query within another SQL query .alter

-- EXAMPLE: get names of all students who scored more than class average.
-- Step 1. Find the avg of class
-- Step 2. Find the names of students with marks > avg.

CREATE DATABASE IF NOT exists newcollege;
USE newcollege;
SHOW DATABASES;


CREATE TABLE IF NOT EXISTS newstudent (
  rollno INT PRIMARY KEY,
  name VARCHAR(50),
  marks INT NOT NULL,
  grade VARCHAR(1),
  city VARCHAR(20)
);

CREATE TABLE newstudent (
  rollno INT PRIMARY KEY,
  name VARCHAR(50),
  marks INT,
  grade CHAR(1),
  city VARCHAR(50)
);


INSERT INTO newstudent (rollno, name, marks, grade, city) VALUES 
(101, 'Abhi', 57, 'A', 'Deoria'),
(102, 'Neha', 45, 'B', 'GB'),
(103, 'Roshan', 43, 'A', 'GKP'),
(104, 'Janat', 55, 'C', 'Kushinagar'),
(105, 'Mohan', 57, 'B', 'Deoria'),
(106, 'Arthaw', 53, 'B', 'Gopalganj'); 

INSERT INTO newstudent(rollno, name, marks, grade, city) 
VALUES (107, 'Ravi', 99, 'A', 'Delhi' );

UPDATE newstudent
SET marks = 48
WHERE rollno = 107;

select * from newstudent;

SELECT AVG(marks)
FROM newstudent;

SELECT name, marks
FROM newstudent
WHERE marks > 50;

SELECT name, marks
FROM newstudent
WHERE marks > (SELECT AVG(marks) FROM newstudent);


-- EX 2. Find the names of all students with even roll numbers.
-- step 1. Find the even roll numbers.
-- step 2. Find the names of students with even roll no

-- SELECT rollno FROM newstudent WHERE rollno % 2 = 0;
-- SELECT name FROM newstudent WHERE rollno IN (102, 104, 106);

SELECT name, rollno 
FROM newstudent 
WHERE rollno IN (
	  SELECT rollno 
	  FROM newstudent
	  WHERE rollno % 2 = 0);
      
      
-- EX 3. Find the max marks from the students of Deoria
-- Step 1. Find the students of Deoria
-- Step 2. Find their max marks using the sublist in step 1

-- SELECT * FROM newstudent WHERE city = 'Deoria';
SELECT MAX(marks)
FROM (SELECT * FROM newstudent WHERE city = 'Deoria') as temp;