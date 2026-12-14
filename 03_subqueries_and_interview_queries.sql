-- 1. Second Highest Salary using Subquery
SELECT MAX(salary) AS second_highest_salary
FROM Employees
WHERE salary < (SELECT MAX(salary) FROM Employees);

-- 2. Employees earning above their department's average salary
SELECT emp_name, salary, dept_id
FROM Employees e1
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees e2
    WHERE e1.dept_id = e2.dept_id
);

-- 3. Categorizing salary bands using CASE
SELECT emp_name, salary,
    CASE 
        WHEN salary >= 85000 THEN 'Senior Band'
        WHEN salary >= 70000 THEN 'Mid Band'
        ELSE 'Entry Band'
    END AS salary_tier
FROM Employees;
