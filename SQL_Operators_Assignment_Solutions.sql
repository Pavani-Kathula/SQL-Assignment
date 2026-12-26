-- SQL Operators Assignment - Complete Solutions
-- MySQL | Table: employees(emp_id, name, salary)

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10, 2)
);

INSERT INTO employees (emp_id, name, salary) VALUES
(101, 'Ravi', 45000),
(102, 'Anita', 52000),
(103, 'Kiran', 38000),
(104, 'Sneha', 60000),
(105, 'Arjun', 41000);

-- 1. Annual salary of all employees.
SELECT name, salary * 12 AS annual_salary FROM employees;
-- Expected: Ravi 540000; Anita 624000; Kiran 456000; Sneha 720000; Arjun 492000.

-- 2. Salary after adding a bonus of 5000.
SELECT name, salary + 5000 AS bonus_salary FROM employees;
-- Expected: Ravi 50000; Anita 57000; Kiran 43000; Sneha 65000; Arjun 46000.

-- 3. Salary after a 10% hike.
SELECT name, salary + salary * 0.10 AS hike_salary FROM employees;
-- Expected: Ravi 49500; Anita 57200; Kiran 41800; Sneha 66000; Arjun 45100.

-- 4. Monthly tax of 5% on salary.
SELECT name, salary * 0.05 AS monthly_tax FROM employees;
-- Expected: Ravi 2250; Anita 2600; Kiran 1900; Sneha 3000; Arjun 2050.

-- 5. Remainder when emp_id is divided by 2.
SELECT emp_id, emp_id % 2 AS remainder FROM employees;
-- Expected: 101=1; 102=0; 103=1; 104=0; 105=1.

-- 6. Employees whose salary is greater than 45000.
SELECT * FROM employees WHERE salary > 45000;
-- Expected: Anita (102, 52000); Sneha (104, 60000).

-- 7. Employees whose salary is less than or equal to 41000.
SELECT * FROM employees WHERE salary <= 41000;
-- Expected: Kiran (103, 38000); Arjun (105, 41000).

-- 8. Employee whose name is 'Sneha'.
SELECT * FROM employees WHERE name = 'Sneha';
-- Expected: Sneha (104, 60000).

-- 9. Employees whose emp_id is not equal to 103.
SELECT * FROM employees WHERE emp_id <> 103;
-- Expected: Ravi, Anita, Sneha, Arjun.

-- 10. Employees whose salary is between 40000 and 55000 (inclusive).
SELECT * FROM employees WHERE salary BETWEEN 40000 AND 55000;
-- Expected: Ravi (45000); Anita (52000); Arjun (41000).

-- 11. Salary > 40000 AND emp_id < 105.
SELECT * FROM employees WHERE salary > 40000 AND emp_id < 105;
-- Expected: Ravi (101, 45000); Anita (102, 52000); Sneha (104, 60000).

-- 12. Employees named Ravi OR Arjun.
SELECT * FROM employees WHERE name = 'Ravi' OR name = 'Arjun';
-- Expected: Ravi (101, 45000); Arjun (105, 41000).

-- 13. Employees whose salary is NOT greater than 50000.
SELECT * FROM employees WHERE NOT (salary > 50000);
-- Expected: Ravi (101, 45000); Kiran (103, 38000); Arjun (105, 41000).

-- 14. Name and annual salary where annual salary is above 500000.
SELECT name, salary * 12 AS annual_salary
FROM employees
WHERE salary * 12 > 500000;
-- Expected: Ravi 540000; Anita 624000; Sneha 720000.

-- 15. Salary > 40000, 10%-hike salary < 60000, and emp_id is not 102.
SELECT * FROM employees
WHERE salary > 40000
  AND salary + salary * 0.10 < 60000
  AND emp_id <> 102;
-- Expected: Ravi (101, 45000); Arjun (105, 41000).
