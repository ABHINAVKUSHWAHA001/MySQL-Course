-- HOW TO CREATE A TABLE. 

CREATE DATABASE college;
CREATE DATABASE if not exists college;  
-- it is used to you dont know before table exist or not,
-- “Agar ye cheez pehle se exist NAHI karti, tabhi isse create karo”

DROP DATABASE IF EXISTS comapny; -- “Agar ye cheez pehle se exist NAHI karti, tabhi isse create karo”

USE college;

CREATE TABLE student (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  age INT NOT NULL
);

INSERT INTO student VALUES(1, "AMAN", 24);
INSERT INTO student VALUES(2, "ABHI", 22);
INSERT INTO student VALUES(3, "ROHAN", 30);

SELECT * FROM student;

SHOW DATABASES; 
SHOW TABLES;