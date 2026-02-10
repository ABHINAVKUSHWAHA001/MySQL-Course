-- (CONSTRAINTS)- are used to specify rules for data in a table . and his types--
-- 1. NOT NULL - columns connot have a null value. (col1 int NOT NULL)
-- 2. UNIQUE - all values in column are different (col2 int UNIQUE)

-- PRIMARY KEY - make a column unique and not null but used only for one .

CREATE DATABASE college;
USE college;

CREATE TABLE student (
  rollno INT PRIMARY KEY,
  name VARCHAR(50)
);

SELECT * FROM student;

-- CREATE TABLE temp1 (
--   id INT UNIQUE
-- );

-- INSERT INTO temp1 VALUES (102); -- isko ak bar execute karne ke baad niche wala execute nhi hoga (duplicate entry ) dega 'error'
-- -- INSERT INTO temp1 VALUES (102);

-- SELECT * FROM temp1;  -- End temp1.

CREATE TABLE temp2 (
  id INT,
  name VARCHAR(50),
  age INT,
  city VARCHAR(20),
  PRIMARY KEY (id, name) -- dono ka combination Unique hoga , ho sakta hai dono ka duplicate ho id but isme - dono ka combination unique hoga.
); 


CREATE TABLE emp (  -- sets the (default value) of a column
  id INT,
  salary INT DEFAULT 20000
);

INSERT INTO emp (id) VALUES (101);
SELECT * FROM emp;

 
-- Constraints - (CHECK). it can limit the values allowed in a column.
CREATE TABLE city(
  id INT PRIMARY KEY,
  city VARCHAR(50),
  age INT,
  CONSTRAINT age_check CHECK (age >= 18 AND city = 'DELHI')
);

SELECT * FROM city;