CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

INSERT INTO Department (department_id, department_name) VALUES 
(1, 'HR'),
(2, 'Engineering'),
(3, 'Marketing'),
(4, 'Finance');

INSERT INTO Employee (employee_id, first_name, last_name, salary, department_id) VALUES 
(101, 'Rahul', 'Sharma', 65000.00, 2),
(102, 'Priya', 'Patel', 48000.00, 1),
(103, 'Amit', 'Kumar', 75000.00, 2),
(104, 'Neha', 'Singh', 52000.00, 3),
(105, 'Suresh', 'Rao', 45000.00, 4);

-- 1. Display all employee records
SELECT * FROM Employee;

-- 2. Display unique department names
SELECT DISTINCT department_name FROM Department;

-- 3. Retrieve employees earning more than 50,000
SELECT * FROM Employee WHERE salary > 50000;

-- 4. Display employees belonging to a specific department
SELECT * FROM Employee WHERE department_id = 2;

-- 5. Retrieve employees whose salary falls between two given values
SELECT * FROM Employee WHERE salary BETWEEN 40000 AND 60000;

-- 6. Display employees working in selected departments using the IN operator
SELECT * FROM Employee WHERE department_id IN (1, 2, 3);

-- 7. Sort employees by salary in descending order
SELECT * FROM Employee ORDER BY salary DESC;

-- 8. Retrieve records using multiple conditions with AND, OR, and NOT operators
SELECT * FROM Employee WHERE (department_id = 2 OR salary > 60000) AND NOT (department_id = 1);
