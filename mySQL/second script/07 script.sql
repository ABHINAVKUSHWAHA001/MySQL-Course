-- TABLE RELATED QUERIES - (ALTER) to change the schema
-- (schema) - Design (Columns, datatypes, constraint)  Yani hum kuch changes karne hote hai schema ke andar to alter command ka use karte hai.
-- ADD Column, DROP column, Rename Table
-- Table safe create
CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE IF NOT EXISTS student (
  rollno INT PRIMARY KEY,
  name VARCHAR(50),
  marks INT NOT NULL,
  grade VARCHAR(1),
  city VARCHAR(20)
);

-- Fresh data insert
INSERT INTO student (rollno, name, marks, grade, city) VALUES 
(1, 'Abhi', 50, 'A', 'Deoria'),
(2, 'Neha', 43, 'B', 'GB'),
(3, 'Roshan', 42, 'A', 'GKP'),
(4, 'Janat', 55, 'C', 'Kushinagar'),
(5, 'Mohan', 57, 'B', 'Deoria'),
(6, 'Arthaw', 57, 'B', 'Gopalganj'); 

select * from student;

-- ADD COLUMN
ALTER TABLE student
ADD COLUMN age INT NOT NULL DEFAULT 19;

-- DROP COLUMN
-- ALTER TABLE student
-- Drop COLUMN age;

-- RENAME COLUMN (change)
ALTER TABLE student
CHANGE age stu_age INT;

-- REANME COLUMN (DROP)
ALTER TABLE student
DROP COLUMN stu_age;

-- RENAME TABLE 
-- ALTER TABLE student 
-- RENAME TO stu;

ALTER TABLE  stu
RENAME TO student;