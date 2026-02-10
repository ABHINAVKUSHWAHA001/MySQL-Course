-- Practics question 
-- create a table inside this DB to store employee info (id, name, salary)

CREATE DATABASE company;

CREATE TABLE employee (
  id INT PRIMARY KEY,
  name VARCHAR (50),
  salary INT
);

INSERT INTO employee (id, name, salary) VALUES (1, "ABHI", 30000), (2, "Sourabh", 40000), (3, "Sikandar", 50000), (4, "Piyush", 30499), (5, "Kishan", 48400);

SELECT * FROM employee;