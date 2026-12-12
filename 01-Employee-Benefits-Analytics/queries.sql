-- IT-697 Experiential Learning | Module One SQL Lab
-- Author: Llana Turner | December 11, 2026
-- Project: Employee Benefits Analytics | Dialect: SQLite
-- Results below are reported training results, not independently executed.

-- 01. Return all active employees.
-- Reported: 4,396 rows.
SELECT *
FROM employees
WHERE employment_status = 'Active';

-- 02. Count active employees.
-- Reported: 4,396.
SELECT COUNT(employment_status)
FROM employees
WHERE employment_status = 'Active';

-- 03. Identify unique employee locations.
-- Reported: 6 rows.
SELECT DISTINCT location
FROM employees;

-- 04. Calculate average salary rounded to two decimal places.
-- Reported: 93,338.69.
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM employees;

-- 05. Identify the ten highest-paid employees.
-- Reported: 10 rows; maximum salary 154,985.73.
SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 10;

-- 06. Count employees by department, highest headcount first.
-- Reported: 25 departments; largest department ID 17 (247 employees).
SELECT COUNT(department_id) AS employee_count, department_id
FROM employees
GROUP BY department_id
ORDER BY employee_count DESC;

-- 07. Identify all benefits-eligible employees.
-- Reported: 3,705 rows.
SELECT employee_id,
       first_name,
       last_name,
       employment_status,
       benefits_eligible
FROM employees
WHERE benefits_eligible = 1;

-- 08. Count all benefits-eligible employees.
-- Reported: 3,705.
SELECT COUNT(*) AS eligible_employee_count
FROM employees
WHERE benefits_eligible = 1;

-- 09. Identify employees earning more than $100,000.
-- Reported: 2,232 rows.
SELECT employee_id,
       first_name,
       last_name,
       salary
FROM employees
WHERE salary > 100000.00
ORDER BY salary DESC;

-- 10. Count benefits-eligible employees by department, highest count first.
-- Reported: 25 departments; department 17 leads with 186 eligible employees.
SELECT department_id,
       COUNT(benefits_eligible) AS eligible_employee_count
FROM employees
WHERE benefits_eligible = 1
GROUP BY department_id
ORDER BY eligible_employee_count DESC;
