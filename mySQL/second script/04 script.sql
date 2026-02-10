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

SELECT * FROM student WHERE marks >= 50;
SELECT * FROM student WHERE marks >= 40 AND city = 'Deoria';
