CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE IF NOT EXISTS student (
  rollno INT PRIMARY KEY,
  name VARCHAR(50)
);

SELECT * FROM student;

INSERT INTO student
(rollno, name)
VALUES
(191, "Abhi"),
(192, "Ram"),
(193, "Rohan");

INSERT INTO student (rollno, name) VALUES (194, "Sohan");