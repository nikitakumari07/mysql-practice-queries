DROP DATABASE IF EXISTS company_practice;
CREATE DATABASE company_practice;
USE company_practice;
CREATE TABLE employees (emp_id INT PRIMARY KEY AUTO_INCREMENT,
 first_name VARCHAR(50),
 last_name VARCHAR(50),
 email VARCHAR(100), 
 salary INT,
 department VARCHAR(50), 
 city VARCHAR(50), 
 hire_date DATE, dept_id INT
);

CREATE TABLE departments (dept_id INT PRIMARY KEY,
 department_name VARCHAR(50),
 location VARCHAR(50)
);

INSERT INTO departments VALUES
(101, 'IT', 'Delhi'),
(102, 'HR', 'Mumbai'),
(103, 'Sales', 'Pune'),
(104, 'Marketing', 'Delhi'),
(105, 'Finance', 'Mumbai');

INSERT INTO employees VALUES
(1, 'Amit', 'Sharma', 'amit@gmail.com', 50000, 'IT', 'Delhi', '2021-06-15', 101),
(2, 'Sita', 'Verma', 'sita@yahoo.com', 35000, 'HR', 'Mumbai', '2022-03-10', 102),
(3, 'Rohan', 'Singh', 'rohan@gmail.com', 70000, 'Sales', 'Pune', '2020-11-01', 103),
(4, 'Anjali', 'Mehta', 'anjali@gmail.com.org', 45000, 'Marketing', 'Delhi', '2023-01-20', 104),
(5,  'Karan', 'Malhotra', 'karan@gmail.com', 60000, 'IT', 'Delhi', '2024-02-05', 105),
(6, 'Priya', 'Kapoor', 'priya@yahoo.com', 30000, 'Finance', 'Mumbai', '2023-07-18', 106),
(7, 'Arjun', 'Reddy', 'arjun@company.org', 55000, 'Sales', 'Pune', '2021-09-25', 107),
(8, 'Neha', 'Joshi', 'neha@gmail.com', 40000, 'HR', 'Mumbai', '2022-12-05', 108);

SELECT  departments.department_name
FROM departments
LEFT OUTER JOIN employees
ON employees.dept_id = departments.dept_id
WHERE employees.emp_id IS NULL;

SELECT * FROM employees
WHERE first_name LIKE 'S%';


SELECT * FROM employees
WHERE email LIKE '%company%';

SELECT * FROM employees
WHERE first_name LIKE 'A%' AND first_name LIKE '%t';

SELECT * FROM employees
WHERE hire_date > '2022-12-30';

SELECT * FROM employees
WHERE hire_date < '2021-01-01';

SELECT * FROM employees
WHERE city = 'Mumbai';

SELECT employees.first_name , employees.last_name, departments.department_name
FROM employees
LEFT JOIN departments
ON employees.dept_id = departments.dept_id
WHERE departments.department_name != 'Sales';

SELECT * FROM employees
WHERE salary > 40000;

SELECT * FROM employees
WHERE salary < 50000;

SELECT * FROM employees
WHERE first_name NOT LIKE 'R%';

SELECT * FROM employees
WHERE salary BETWEEN 25000 AND 35000;

SELECT * FROM employees
WHERE emp_id BETWEEN 1 AND 5;

SELECT department_name , location 
FROM departments;

SELECT * FROM employees
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';

SELECT * FROM employees
WHERE email LIKE '%.org';

SELECT * FROM employees
WHERE first_name LIKE '_a%';

SELECT employees.first_name, employees.last_name, departments.department_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
WHERE departments.location = 'Mumbai';

SELECT employees.*, departments.*
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;


SELECT employees.first_name, employees.last_name,employees.salary, departments.department_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
WHERE employees.salary > 40000;

SELECT employees.first_name, employees.last_name, departments.location
FROM employees
INNER JOIN departments
ON employees.dept_id=departments.dept_id
WHERE departments.location = 'Delhi';

SELECT e.first_name, e.last_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.department_name != 'HR';

SELECT * FROM employees
WHERE hire_date BETWEEN '2024-01-01' AND '2024-03-31';

SELECT * FROM employees
WHERE last_name LIKE '%ee';

SELECT * FROM employees
WHERE  first_name REGEXP '^[A-M]';

SELECT employees.first_name, employees.last_name,employees.salary, departments.department_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
WHERE departments.department_name = 'IT' AND employees.salary BETWEEN 30000 AND 70000;

SELECT employees.first_name, employees.last_name, employees.email, departments.location
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
WHERE employees.email LIKE '%.org' AND departments.location = 'Mumbai';


SELECT employees.first_name,employees.last_name, employees.salary, departments.department_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
WHERE employees.salary >50000 AND departments.department_name != 'Sales';


SELECT employees.first_name, employees.last_name,employees.hire_date, departments.location
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
WHERE employees.hire_date BETWEEN '2020-01-01' AND '2022-12-31' AND departments.location = 'Delhi';














