-- GROUP BY Clause Assignment
-- Table: empl
-- Columns: eid, ename, salary, job, deptid

-- 1. Display the number of employees in each department.
SELECT deptid, COUNT(*) AS total_employees
FROM empl
GROUP BY deptid;

-- 2. Find the total salary paid for each job.
SELECT job, SUM(salary) AS total_salary
FROM empl
GROUP BY job;

-- 3. Display the highest and lowest salary in each department.
SELECT deptid,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM empl
GROUP BY deptid;

-- 4. Find the average salary of each department,
--    considering only employees who earn more than 26000.
SELECT deptid, AVG(salary) AS average_salary
FROM empl
WHERE salary > 26000
GROUP BY deptid;

-- 5. Count the employees for each combination of deptid and job.
SELECT deptid, job, COUNT(*) AS total_employees
FROM empl
GROUP BY deptid, job;
