-- (FOREIGN KEY) - get reference from primary key
-- HOW TO VISUALISE DATA AS LIKE GRAPH IN SQL - YOU CAN GO DATABASE AND THEN CLICK REVERSE ENGINEERS AND DRAW THE GRAPH . (AFTER QURIES EXECUTE) 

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

-- Parent Key
CREATE TABLE dept (    
  id INT PRIMARY KEY,
  name VARCHAR(50)
);

INSERT INTO dept
VALUES
(101, "ENGLISH"),
(102, "SCIENCE");

SELECT * FROM dept;

UPDATE dept  -- ye update karne par automatically teacher class me changes honge.
SET id = 103
WHERE id = 102;

-- Child Key
CREATE TABLE teacher (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES dept(id)
  ON UPDATE CASCADE  -- It is a CASCADE Forein key - whenever change into (parent) then auto changes in (child) there are used CASCADE.
  ON DELETE CASCADE  -- jab apki jarurat ho tabhi isko use kar sakte hai jab parent key me kuch changes honge to child key me bhi changes honge.
);

INSERT INTO teacher
VALUES
(101, "Sp sir", 101),
(102, "Jp sir", 102);

SELECT * FROM teacher;






