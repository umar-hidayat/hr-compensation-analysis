-- ============================================================================
-- 1. Employee Distribution and Average Salary by Region
-- Goal: Identify operational coverage across regions and surface regions
--       with zero active employees using LEFT JOIN.
-- ============================================================================
SELECT
    r.region_name,
    COUNT(e.employee_id) AS employee_count,
    ROUND(AVG(e.salary), 2) AS avg_salary
FROM regions r
LEFT JOIN countries c ON r.region_id = c.region_id
LEFT JOIN locations l ON c.country_id = l.country_id
LEFT JOIN departments d ON l.location_id = d.location_id
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY r.region_name;

-- ============================================================================
-- 2. Employees Earning Above Their Job Title Average
-- Goal: Evaluate employees compensated above the internal benchmark
--       for their specific role (job_id).
-- ============================================================================
WITH job_avg_salaries AS (
    SELECT
        e.first_name,
        j.job_title,
        e.salary,
        AVG(e.salary) OVER (PARTITION BY e.job_id) AS avg_job_salary
    FROM employees e
    INNER JOIN jobs j ON e.job_id = j.job_id
)
SELECT
    first_name,
    job_title,
    salary,
    ROUND(avg_job_salary, 2) AS avg_job_salary
FROM job_avg_salaries
WHERE salary > avg_job_salary;

-- ============================================================================
-- 3. Salary Contribution Percentage by Department
-- Goal: Calculate each employee's share of their department's total payroll.
-- ============================================================================
WITH department_payroll AS (
    SELECT
        e.first_name,
        d.department_name,
        e.salary,
        SUM(e.salary) OVER (PARTITION BY e.department_id) AS total_department_salary
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
)
SELECT
    first_name,
    department_name,
    salary,
    total_department_salary,
    ROUND((salary / total_department_salary) * 100, 2) AS contribution_pct
FROM department_payroll;

-- ============================================================================
-- 4. Department Salary Range (Max vs Min Gap)
-- Goal: Measure compensation spread between the highest- and lowest-paid
--       employees within each department.
-- ============================================================================
SELECT
    d.department_name,
    MAX(e.salary) AS max_salary,
    MIN(e.salary) AS min_salary,
    MAX(e.salary) - MIN(e.salary) AS salary_gap
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;