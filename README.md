# HR Compensation & Distribution Analysis (SQL)

This project analyzes employee distribution, payroll allocation, and compensation benchmarks across departments, roles, and regions using **PostgreSQL**.

## Dataset & Environment
- **Source:** [SQLTutorial HR Sample Database](https://www.sqltutorial.org/sql-sample-database/)
- **Database Engine:** PostgreSQL 16.16
- **Tables used:** `employees`, `departments`, `jobs`, `locations`, `countries`, `regions`

## Repository Structure
```text
hr-compensation-analysis/
├── hr_compensation_analysis.sql
└── README.md

```

## Key Business Questions & Insights

1. **Employee Distribution and Average Salary by Region**
* Uses a `LEFT JOIN` chain starting from `regions` to ensure regions with no assigned staff are still reported.
* **Insight:** Only 2 of 4 regions currently have active employees (**Americas**: 32, avg salary $7,756.25; **Europe**: 8, avg salary $9,275.00). **Asia** and **Middle East and Africa** currently have 0 employees.


2. **Employees Earning Above Their Job Title Average**
* Uses a **CTE** combined with `AVG() OVER (PARTITION BY job_id)` to compare individual salaries against role benchmarks without collapsing rows.
* **Insight:** Identifies 14 employees earning above the average compensation for their respective job titles.


3. **Salary Contribution Percentage by Department**
* Uses a **CTE** and `SUM() OVER (PARTITION BY department_id)` to compute each employee's share of total department payroll, rounded to 2 decimal places in the presentation layer.
* **Insight:** Highlights single-person departments (**Administration**, **Human Resources**, **Public Relations**) where one employee accounts for 100% of departmental payroll, as well as compensation concentration in larger teams.


4. **Department Salary Range (Max vs Min Gap)**
* Uses `MAX()`, `MIN()`, and `GROUP BY` to measure internal pay spread per department.
* **Insight:** **Purchasing** has the widest salary gap ($8,500.00, ranging from $2,500.00 to $11,000.00), while single-employee departments show a $0.00 spread.



## SQL Concepts Applied

* Multi-table `INNER JOIN` & `LEFT JOIN`
* Common Table Expressions (`WITH` / CTE)
* Window Functions (`AVG() OVER`, `SUM() OVER`)
* Aggregations (`COUNT`, `AVG`, `MAX`, `MIN`) & `GROUP BY`
* Presentation-layer rounding (`ROUND`)

## How to Run

1. Load the `sqltutorial` HR schema and sample data into your local PostgreSQL database.
2. Execute the script via `psql`:
```bash
psql -U postgres -d sqltutorial -f hr_compensation_analysis.sql 
```