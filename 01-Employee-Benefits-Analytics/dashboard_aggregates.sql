-- Dashboard aggregate dataset (SQLite)
-- Generates anonymous aggregate rows used by dashboard.html.
-- Salary ranges are mutually exclusive; > $100,000 is counted separately.
SELECT
    d.department_id,
    d.department_name,
    e.employment_status,
    e.benefits_eligible,
    CASE
        WHEN salary < 50000 THEN '< $50k'
        WHEN salary < 75000 THEN '$50k–$74,999'
        WHEN salary < 100000 THEN '$75k–$99,999'
        WHEN salary < 125000 THEN '$100k–$124,999'
        ELSE '$125k+'
    END AS salary_band,
    COUNT(*) AS employees,
    ROUND(SUM(salary), 2) AS total_salary,
    MAX(salary) AS highest_salary,
    SUM(CASE WHEN salary > 100000 THEN 1 ELSE 0 END) AS over_100k
FROM employees e
JOIN departments d USING (department_id)
GROUP BY 1, 2, 3, 4, 5
ORDER BY 1, 3, 4, 5;
