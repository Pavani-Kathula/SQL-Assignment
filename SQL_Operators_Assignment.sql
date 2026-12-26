-- SQL Special Operators Assignment 

-- STEP 1: Create the employees table.
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30),
    dept_name VARCHAR(20),
    salary INT,
    manager_id INT,
    city VARCHAR(20)
);

-- STEP 2: Insert the supplied employee records.
INSERT INTO employees (emp_id, emp_name, dept_name, salary, manager_id, city)
VALUES
(101, 'Ravi',   'IT',      75000, NULL, 'Hyderabad'),
(102, 'Priya',  'HR',      48000, 101,  'Chennai'),
(103, 'Arun',   'IT',      62000, 101,  'Bangalore'),
(104, 'Sita',   'Sales',   39000, 102,  'Hyderabad'),
(105, 'Kiran',  'Sales',   45000, 102,  'Pune'),
(106, 'Meena',  'HR',      55000, 101,  NULL),
(107, 'Rahul',  'IT',      30000, 103,  'Chennai'),
(108, 'Anjali', 'Finance', 68000, NULL, 'Mumbai');

-- Check that all 8 rows were inserted.
SELECT * FROM employees;

-- Q1. Employees with salary between 40000 and 60000 (inclusive).
SELECT emp_name
FROM employees
WHERE salary BETWEEN 40000 AND 60000;
-- output: Priya, Kiran, Meena.

-- Q2. Employees whose salary is NOT between 40000 and 60000.
SELECT emp_name
FROM employees
WHERE salary NOT BETWEEN 40000 AND 60000;
-- output: Ravi, Arun, Sita, Rahul, Anjali.

-- Q3. Employees living in Hyderabad or Chennai, using IN.
SELECT emp_name
FROM employees
WHERE city IN ('Hyderabad', 'Chennai');
-- output: Ravi, Priya, Sita, Rahul.

-- Q4. Employees who are not in IT or HR.
SELECT emp_name
FROM employees
WHERE dept_name NOT IN ('IT', 'HR');
-- output: Sita, Kiran, Anjali.

-- Q5. Names starting with A.
SELECT emp_name
FROM employees
WHERE emp_name LIKE 'A%';
-- output: Arun, Anjali.

-- Q6. Names ending with a.
SELECT emp_name
FROM employees
WHERE emp_name LIKE '%a';
-- output: Priya, Sita, Meena.

-- Q7. Names whose second letter is i.
SELECT emp_name
FROM employees
WHERE emp_name LIKE '_i%';
-- output: Sita, Kiran.

-- Q8. Names containing exactly five letters.
SELECT emp_name
FROM employees
WHERE emp_name LIKE '_____';
-- output: Priya, Kiran, Meena, Rahul.

-- Q9. Employees who have no manager.
SELECT emp_name
FROM employees
WHERE manager_id IS NULL;
-- output: Ravi, Anjali.

-- Q10. Employees whose city is recorded (not NULL).
SELECT emp_name
FROM employees
WHERE city IS NOT NULL;
-- output: Ravi, Priya, Arun, Sita, Kiran, Rahul, Anjali.

-- Q11. Employees who manage at least one person, using EXISTS.
SELECT m.emp_name
FROM employees AS m
WHERE EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.manager_id = m.emp_id
);
-- output: Ravi, Priya, Arun.

-- Q12. Employees who do not manage anyone, using NOT EXISTS.
SELECT m.emp_name
FROM employees AS m
WHERE NOT EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.manager_id = m.emp_id
);
-- output: Sita, Kiran, Meena, Rahul, Anjali.

-- Q13. Employees earning more than ANY Sales employee.
SELECT emp_name
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE dept_name = 'Sales'
);
-- output: Ravi, Priya, Arun, Kiran, Meena, Anjali.

-- Q14. Employees earning more than ALL HR employees.
SELECT emp_name
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE dept_name = 'HR'
);
-- output: Ravi, Arun, Anjali.
