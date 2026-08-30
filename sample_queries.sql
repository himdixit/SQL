-- ============================================================================
-- SAMPLE SQL QUERIES FOR INTERVIEW PREPARATION
-- PostgreSQL Database - Learning Complex Query Patterns
-- ============================================================================

-- ============================================================================
-- SECTION 1: BASIC TABLE CREATION
-- ============================================================================

-- Create Employees Table
CREATE TABLE IF NOT EXISTS employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    hire_date DATE,
    salary DECIMAL(10, 2),
    department_id INT,
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Departments Table
CREATE TABLE IF NOT EXISTS departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    budget DECIMAL(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Projects Table
CREATE TABLE IF NOT EXISTS projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(12, 2),
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'Active'
);

-- Create Project Assignments Table
CREATE TABLE IF NOT EXISTS project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role VARCHAR(50),
    assignment_date DATE,
    hours_allocated DECIMAL(5, 2),
    UNIQUE(employee_id, project_id)
);

-- Create Salaries History Table
CREATE TABLE IF NOT EXISTS salary_history (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    old_salary DECIMAL(10, 2),
    new_salary DECIMAL(10, 2),
    change_date DATE,
    reason VARCHAR(100)
);

-- ============================================================================
-- SECTION 2: INSERT SAMPLE DATA
-- ============================================================================

-- Insert Departments
INSERT INTO departments (department_name, location, budget) VALUES
('Engineering', 'New York', 500000.00),
('Sales', 'Los Angeles', 300000.00),
('Marketing', 'Chicago', 200000.00),
('HR', 'New York', 150000.00),
('Finance', 'Boston', 250000.00);

-- Insert Employees
INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary, department_id, manager_id) VALUES
('John', 'Smith', 'john.smith@company.com', '555-0101', '2020-01-15', 85000.00, 1, NULL),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0102', '2020-06-20', 75000.00, 1, 1),
('Michael', 'Brown', 'michael.brown@company.com', '555-0103', '2021-03-10', 70000.00, 1, 1),
('Emily', 'Davis', 'emily.davis@company.com', '555-0104', '2020-09-01', 65000.00, 2, 5),
('Robert', 'Wilson', 'robert.wilson@company.com', '555-0105', '2021-02-15', 72000.00, 2, 5),
('Jessica', 'Martinez', 'jessica.martinez@company.com', '555-0106', '2019-11-05', 95000.00, 3, NULL),
('David', 'Anderson', 'david.anderson@company.com', '555-0107', '2022-01-20', 60000.00, 3, 6),
('Lisa', 'Taylor', 'lisa.taylor@company.com', '555-0108', '2021-07-12', 68000.00, 4, NULL),
('James', 'Thomas', 'james.thomas@company.com', '555-0109', '2020-05-18', 90000.00, 5, NULL),
('Patricia', 'Jackson', 'patricia.jackson@company.com', '555-0110', '2022-03-08', 65000.00, 5, 9);

-- Insert Projects
INSERT INTO projects (project_name, description, start_date, end_date, budget, department_id, status) VALUES
('Mobile App Development', 'Build new mobile application', '2023-01-01', '2024-01-01', 150000.00, 1, 'Active'),
('Website Redesign', 'Redesign company website', '2023-02-01', '2023-12-31', 80000.00, 1, 'Completed'),
('Sales Dashboard', 'Create analytics dashboard', '2023-03-01', '2024-06-30', 120000.00, 3, 'Active'),
('CRM Implementation', 'Implement new CRM system', '2023-04-01', '2024-03-31', 200000.00, 2, 'In Progress'),
('Market Research', 'Conduct market analysis', '2023-05-01', '2023-08-31', 50000.00, 3, 'Completed'),
('Infrastructure Upgrade', 'Upgrade server infrastructure', '2023-06-01', '2024-12-31', 300000.00, 1, 'Active');

-- Insert Project Assignments
INSERT INTO project_assignments (employee_id, project_id, role, assignment_date, hours_allocated) VALUES
(1, 1, 'Tech Lead', '2023-01-01', 40),
(2, 1, 'Developer', '2023-01-01', 40),
(3, 1, 'Developer', '2023-01-15', 35),
(1, 6, 'Tech Lead', '2023-06-01', 20),
(2, 2, 'Developer', '2023-02-01', 40),
(4, 3, 'Analyst', '2023-03-01', 30),
(5, 3, 'Developer', '2023-03-15', 35),
(6, 4, 'Project Manager', '2023-04-01', 40),
(7, 4, 'Analyst', '2023-04-15', 25),
(8, 5, 'Researcher', '2023-05-01', 40),
(9, 6, 'Infrastructure Manager', '2023-06-01', 40);

-- Insert Salary History
INSERT INTO salary_history (employee_id, old_salary, new_salary, change_date, reason) VALUES
(1, 80000.00, 85000.00, '2023-01-15', 'Promotion'),
(2, 70000.00, 75000.00, '2023-06-01', 'Annual Raise'),
(3, 65000.00, 70000.00, '2023-07-15', 'Annual Raise'),
(4, 60000.00, 65000.00, '2023-09-01', 'Performance Bonus'),
(5, 68000.00, 72000.00, '2023-10-15', 'Promotion');

-- ============================================================================
-- SECTION 3: SIMPLE SELECT QUERIES
-- ============================================================================

-- 1. Select all employees with their salary
SELECT employee_id, first_name, last_name, salary 
FROM employees 
ORDER BY salary DESC;

-- 2. Select employees from specific department
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Engineering';

-- ============================================================================
-- SECTION 4: AGGREGATE FUNCTIONS
-- ============================================================================

-- 3. Count employees per department
SELECT d.department_name, COUNT(e.employee_id) as employee_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;

-- 4. Average salary per department
SELECT d.department_name, 
       ROUND(AVG(e.salary), 2) as avg_salary,
       COUNT(e.employee_id) as employee_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY avg_salary DESC;

-- 5. Total budget spent on projects by department
SELECT d.department_name,
       SUM(p.budget) as total_project_budget,
       COUNT(p.project_id) as project_count
FROM departments d
LEFT JOIN projects p ON d.department_id = p.department_id
GROUP BY d.department_id, d.department_name
HAVING SUM(p.budget) > 0
ORDER BY total_project_budget DESC;

-- ============================================================================
-- SECTION 5: HAVING CLAUSE & FILTERING
-- ============================================================================

-- 6. Departments with more than 2 employees
SELECT d.department_name, COUNT(e.employee_id) as employee_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 2
ORDER BY employee_count DESC;

-- 7. Employees earning above average salary
SELECT e.first_name, e.last_name, e.salary,
       d.department_name,
       (SELECT ROUND(AVG(salary), 2) FROM employees) as avg_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > (SELECT AVG(salary) FROM employees)
ORDER BY e.salary DESC;

-- ============================================================================
-- SECTION 6: MULTIPLE JOINS
-- ============================================================================

-- 8. Employee details with department and project assignments
SELECT e.first_name, e.last_name, 
       d.department_name,
       p.project_name,
       pa.role,
       pa.hours_allocated
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN project_assignments pa ON e.employee_id = pa.employee_id
LEFT JOIN projects p ON pa.project_id = p.project_id
ORDER BY e.first_name, p.project_name;

-- 9. Project details with employee assignments
SELECT p.project_name,
       p.status,
       d.department_name,
       COUNT(DISTINCT pa.employee_id) as assigned_employees,
       SUM(pa.hours_allocated) as total_hours_allocated,
       p.budget
FROM projects p
LEFT JOIN departments d ON p.department_id = d.department_id
LEFT JOIN project_assignments pa ON p.project_id = pa.project_id
GROUP BY p.project_id, p.project_name, p.status, d.department_name, p.budget
ORDER BY p.project_name;

-- ============================================================================
-- SECTION 7: SUBQUERIES
-- ============================================================================

-- 10. Employees with highest salary in each department
SELECT e.first_name, e.last_name, e.salary, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(salary) 
    FROM employees e2 
    WHERE e2.department_id = e.department_id
)
ORDER BY d.department_name;

-- 11. Employees assigned to multiple projects
SELECT e.first_name, e.last_name,
       COUNT(pa.project_id) as project_count
FROM employees e
LEFT JOIN project_assignments pa ON e.employee_id = pa.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
HAVING COUNT(pa.project_id) > 1
ORDER BY project_count DESC;

-- 12. Projects with more than 2 team members
SELECT p.project_name,
       COUNT(DISTINCT pa.employee_id) as team_size,
       SUM(pa.hours_allocated) as total_hours
FROM projects p
LEFT JOIN project_assignments pa ON p.project_id = pa.project_id
GROUP BY p.project_id, p.project_name
HAVING COUNT(DISTINCT pa.employee_id) > 2
ORDER BY team_size DESC;

-- ============================================================================
-- SECTION 8: WINDOW FUNCTIONS (ADVANCED)
-- ============================================================================

-- 13. Rank employees by salary within department
SELECT e.first_name, e.last_name, e.salary, 
       d.department_name,
       RANK() OVER (PARTITION BY d.department_id ORDER BY e.salary DESC) as salary_rank,
       DENSE_RANK() OVER (PARTITION BY d.department_id ORDER BY e.salary DESC) as dense_salary_rank
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name, salary_rank;

-- 14. Running total of salary by department
SELECT e.first_name, e.last_name, e.salary,
       d.department_name,
       SUM(e.salary) OVER (PARTITION BY d.department_id ORDER BY e.salary DESC) as running_total
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name, e.salary DESC;

-- 15. Row number within each department
SELECT ROW_NUMBER() OVER (PARTITION BY d.department_id ORDER BY e.salary DESC) as row_num,
       e.first_name, e.last_name, e.salary,
       d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name, row_num;

-- 16. Compare each employee salary with department average
SELECT e.first_name, e.last_name, e.salary,
       d.department_name,
       ROUND(AVG(e.salary) OVER (PARTITION BY d.department_id), 2) as dept_avg_salary,
       ROUND(e.salary - AVG(e.salary) OVER (PARTITION BY d.department_id), 2) as diff_from_avg
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name, e.salary DESC;

-- ============================================================================
-- SECTION 9: COMMON TABLE EXPRESSIONS (CTEs) - WITH CLAUSE
-- ============================================================================

-- 17. CTE to find employees and their salary history
WITH salary_changes AS (
    SELECT sh.employee_id,
           (sh.new_salary - sh.old_salary) as salary_increase,
           ROUND((sh.new_salary - sh.old_salary) / sh.old_salary * 100, 2) as increase_percentage,
           sh.change_date
    FROM salary_history sh
)
SELECT e.first_name, e.last_name,
       sc.salary_increase,
       sc.increase_percentage,
       sc.change_date
FROM salary_changes sc
JOIN employees e ON sc.employee_id = e.employee_id
ORDER BY sc.change_date DESC;

-- 18. Recursive CTE - Employee hierarchy (manager-subordinate relationship)
WITH RECURSIVE employee_hierarchy AS (
    -- Base case: managers (no manager_id)
    SELECT employee_id, first_name, last_name, manager_id, 1 as level
    FROM employees
    WHERE manager_id IS NULL
    
    UNION ALL
    
    -- Recursive case: subordinates
    SELECT e.employee_id, e.first_name, e.last_name, e.manager_id, eh.level + 1
    FROM employees e
    INNER JOIN employee_hierarchy eh ON e.manager_id = eh.employee_id
)
SELECT REPEAT('  ', level - 1) || first_name || ' ' || last_name as employee_name,
       level as hierarchy_level
FROM employee_hierarchy
ORDER BY level, first_name;

-- 19. Multiple CTEs example
WITH department_stats AS (
    SELECT d.department_id,
           d.department_name,
           COUNT(e.employee_id) as emp_count,
           AVG(e.salary) as avg_salary
    FROM departments d
    LEFT JOIN employees e ON d.department_id = e.department_id
    GROUP BY d.department_id, d.department_name
),
project_stats AS (
    SELECT d.department_id,
           COUNT(p.project_id) as project_count,
           SUM(p.budget) as total_budget
    FROM departments d
    LEFT JOIN projects p ON d.department_id = p.department_id
    GROUP BY d.department_id
)
SELECT ds.department_name,
       ds.emp_count,
       ROUND(ds.avg_salary, 2) as avg_salary,
       ps.project_count,
       ROUND(ps.total_budget, 2) as total_budget
FROM department_stats ds
LEFT JOIN project_stats ps ON ds.department_id = ps.department_id
ORDER BY ds.emp_count DESC;

-- ============================================================================
-- SECTION 10: UNION & SET OPERATIONS
-- ============================================================================

-- 20. Union - Combine results (remove duplicates)
SELECT 'Employee' as entity_type, first_name as name, email
FROM employees
WHERE salary > 80000

UNION

SELECT 'Department' as entity_type, department_name, location
FROM departments
ORDER BY entity_type, name;

-- 21. Union All - Combine results (keep duplicates)
SELECT first_name, last_name
FROM employees
WHERE department_id = 1

UNION ALL

SELECT first_name, last_name
FROM employees
WHERE salary > 70000
ORDER BY first_name;

-- ============================================================================
-- SECTION 11: CASE STATEMENTS
-- ============================================================================

-- 22. Salary bracket classification
SELECT first_name, last_name, salary,
       CASE 
           WHEN salary >= 80000 THEN 'Senior'
           WHEN salary >= 70000 THEN 'Mid-Level'
           WHEN salary >= 60000 THEN 'Junior'
           ELSE 'Entry-Level'
       END as salary_bracket
FROM employees
ORDER BY salary DESC;

-- 23. Project status with performance metrics
SELECT p.project_name,
       p.status,
       p.budget,
       COUNT(DISTINCT pa.employee_id) as team_size,
       CASE
           WHEN COUNT(DISTINCT pa.employee_id) = 0 THEN 'No Team Assigned'
           WHEN COUNT(DISTINCT pa.employee_id) <= 2 THEN 'Small Team'
           WHEN COUNT(DISTINCT pa.employee_id) <= 5 THEN 'Medium Team'
           ELSE 'Large Team'
       END as team_size_category
FROM projects p
LEFT JOIN project_assignments pa ON p.project_id = pa.project_id
GROUP BY p.project_id, p.project_name, p.status, p.budget;

-- ============================================================================
-- SECTION 12: ADVANCED PATTERNS - PIVOT/CROSS TAB
-- ============================================================================

-- 24. Department and Project Matrix
SELECT d.department_name,
       COUNT(CASE WHEN p.status = 'Active' THEN 1 END) as active_projects,
       COUNT(CASE WHEN p.status = 'Completed' THEN 1 END) as completed_projects,
       COUNT(CASE WHEN p.status = 'In Progress' THEN 1 END) as in_progress_projects,
       COUNT(p.project_id) as total_projects
FROM departments d
LEFT JOIN projects p ON d.department_id = p.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_projects DESC;

-- ============================================================================
-- SECTION 13: DATE FUNCTIONS
-- ============================================================================

-- 25. Employee tenure calculation
SELECT first_name, last_name, hire_date,
       CURRENT_DATE as today,
       EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date)) as years_employed,
       EXTRACT(MONTH FROM AGE(CURRENT_DATE, hire_date)) as additional_months
FROM employees
ORDER BY hire_date;

-- 26. Project timeline analysis
SELECT project_name, start_date, end_date,
       DATE_PART('day', end_date - start_date) as duration_days,
       CASE
           WHEN CURRENT_DATE < start_date THEN 'Upcoming'
           WHEN CURRENT_DATE BETWEEN start_date AND end_date THEN 'In Progress'
           ELSE 'Completed'
       END as timeline_status
FROM projects
ORDER BY start_date DESC;

-- ============================================================================
-- SECTION 14: STRING FUNCTIONS
-- ============================================================================

-- 27. String manipulation
SELECT employee_id,
       UPPER(first_name || ' ' || last_name) as full_name_upper,
       LOWER(email) as email_lower,
       SUBSTRING(email, 1, POSITION('@' IN email) - 1) as email_username,
       LENGTH(first_name || last_name) as name_length
FROM employees
ORDER BY first_name;

-- ============================================================================
-- SECTION 15: DISTINCT & GROUP BY PATTERNS
-- ============================================================================

-- 28. Find employees assigned to all projects
SELECT e.employee_id, e.first_name, e.last_name,
       COUNT(DISTINCT pa.project_id) as project_assignments
FROM employees e
LEFT JOIN project_assignments pa ON e.employee_id = pa.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
HAVING COUNT(DISTINCT pa.project_id) = (SELECT COUNT(*) FROM projects)
ORDER BY e.first_name;

-- 29. Salary insights by hire date year
SELECT EXTRACT(YEAR FROM hire_date) as hire_year,
       COUNT(*) as employees_hired,
       ROUND(AVG(salary), 2) as avg_salary,
       MIN(salary) as min_salary,
       MAX(salary) as max_salary
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hire_year DESC;

-- ============================================================================
-- SECTION 16: PERFORMANCE QUERIES - INDEX HINTS
-- ============================================================================

-- 30. Identify unused employees (not assigned to any project)
SELECT e.employee_id, e.first_name, e.last_name, 
       d.department_name,
       COUNT(pa.assignment_id) as assignments
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN project_assignments pa ON e.employee_id = pa.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name, d.department_name
HAVING COUNT(pa.assignment_id) = 0
ORDER BY e.first_name;

-- ============================================================================
-- SECTION 16.5: COMPLEX SELF JOIN QUERIES
-- ============================================================================

-- 31. Find employee and their manager name
SELECT e.first_name || ' ' || e.last_name as employee_name,
       e.salary as employee_salary,
       m.first_name || ' ' || m.last_name as manager_name,
       m.salary as manager_salary
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id
ORDER BY e.first_name;

-- 32. Find employees earning more than their manager
SELECT e.first_name || ' ' || e.last_name as employee_name,
       e.salary as employee_salary,
       m.first_name || ' ' || m.last_name as manager_name,
       m.salary as manager_salary,
       (e.salary - m.salary) as salary_difference
FROM employees e
INNER JOIN employees m ON e.manager_id = m.employee_id
WHERE e.salary > m.salary
ORDER BY salary_difference DESC;

-- 33. Find colleagues in the same department
SELECT e1.first_name || ' ' || e1.last_name as employee_1,
       e2.first_name || ' ' || e2.last_name as employee_2,
       d.department_name,
       e1.salary as salary_1,
       e2.salary as salary_2
FROM employees e1
INNER JOIN employees e2 ON e1.department_id = e2.department_id 
  AND e1.employee_id < e2.employee_id
JOIN departments d ON e1.department_id = d.department_id
ORDER BY d.department_name, e1.first_name, e2.first_name;

-- 34. Find manager hierarchy (manager, their manager, etc.)
SELECT e1.first_name || ' ' || e1.last_name as employee_name,
       e2.first_name || ' ' || e2.last_name as direct_manager,
       e3.first_name || ' ' || e3.last_name as manager_manager,
       e4.first_name || ' ' || e4.last_name as senior_manager
FROM employees e1
LEFT JOIN employees e2 ON e1.manager_id = e2.employee_id
LEFT JOIN employees e3 ON e2.manager_id = e3.employee_id
LEFT JOIN employees e4 ON e3.manager_id = e4.employee_id
ORDER BY e1.first_name;

-- 35. Find employees with similar salary (within 5000 range)
SELECT e1.first_name || ' ' || e1.last_name as employee_1,
       e1.salary as salary_1,
       e2.first_name || ' ' || e2.last_name as employee_2,
       e2.salary as salary_2,
       ABS(e1.salary - e2.salary) as salary_difference
FROM employees e1
INNER JOIN employees e2 ON e1.employee_id < e2.employee_id
  AND ABS(e1.salary - e2.salary) <= 5000
ORDER BY e1.first_name, salary_difference;

-- 36. Find employees who have been promoted (comparing salary history)
SELECT e.first_name || ' ' || e.last_name as employee_name,
       sh.old_salary,
       sh.new_salary,
       (sh.new_salary - sh.old_salary) as raise_amount,
       ROUND((sh.new_salary - sh.old_salary) / sh.old_salary * 100, 2) as raise_percentage,
       sh.change_date,
       sh.reason
FROM employees e
INNER JOIN salary_history sh ON e.employee_id = sh.employee_id
ORDER BY sh.change_date DESC;

-- 37. Find employees with the same role in different projects
SELECT pa1.employee_id,
       e.first_name || ' ' || e.last_name as employee_name,
       pa1.role,
       p1.project_name as project_1,
       p2.project_name as project_2,
       pa1.hours_allocated as hours_project_1,
       pa2.hours_allocated as hours_project_2
FROM project_assignments pa1
INNER JOIN project_assignments pa2 ON pa1.employee_id = pa2.employee_id
  AND pa1.role = pa2.role
  AND pa1.project_id < pa2.project_id
INNER JOIN employees e ON pa1.employee_id = e.employee_id
INNER JOIN projects p1 ON pa1.project_id = p1.project_id
INNER JOIN projects p2 ON pa2.project_id = p2.project_id
ORDER BY e.first_name, pa1.role;

-- 38. Find employees assigned to consecutive projects
SELECT DISTINCT e.first_name || ' ' || e.last_name as employee_name,
       p1.project_name as current_project,
       p1.start_date as current_start,
       p1.end_date as current_end,
       p2.project_name as next_project,
       p2.start_date as next_start,
       p2.end_date as next_end,
       (p2.start_date - p1.end_date) as days_between
FROM employees e
INNER JOIN project_assignments pa1 ON e.employee_id = pa1.employee_id
INNER JOIN project_assignments pa2 ON e.employee_id = pa2.employee_id
INNER JOIN projects p1 ON pa1.project_id = p1.project_id
INNER JOIN projects p2 ON pa2.project_id = p2.project_id
WHERE p1.end_date <= p2.start_date
ORDER BY e.first_name, p1.end_date;

-- 39. Department salary comparison - find highest and lowest paid
SELECT d.department_name,
       MAX_SAL.max_salary,
       MAX_EMP.first_name || ' ' || MAX_EMP.last_name as highest_paid_employee,
       MIN_SAL.min_salary,
       MIN_EMP.first_name || ' ' || MIN_EMP.last_name as lowest_paid_employee,
       (MAX_SAL.max_salary - MIN_SAL.min_salary) as salary_range
FROM departments d
LEFT JOIN (
    SELECT e.department_id, MAX(e.salary) as max_salary
    FROM employees e
    GROUP BY e.department_id
) MAX_SAL ON d.department_id = MAX_SAL.department_id
LEFT JOIN employees MAX_EMP ON d.department_id = MAX_EMP.department_id 
  AND MAX_SAL.max_salary = MAX_EMP.salary
LEFT JOIN (
    SELECT e.department_id, MIN(e.salary) as min_salary
    FROM employees e
    GROUP BY e.department_id
) MIN_SAL ON d.department_id = MIN_SAL.department_id
LEFT JOIN employees MIN_EMP ON d.department_id = MIN_EMP.department_id 
  AND MIN_SAL.min_salary = MIN_EMP.salary
ORDER BY d.department_name;

-- 40. Find teams working on the same project
SELECT p.project_name,
       STRING_AGG(e.first_name || ' ' || e.last_name, ', ' ORDER BY e.first_name) as team_members,
       STRING_AGG(pa.role, ', ' ORDER BY e.first_name) as roles,
       COUNT(DISTINCT e.employee_id) as team_size,
       SUM(pa.hours_allocated) as total_hours_allocated
FROM projects p
LEFT JOIN project_assignments pa ON p.project_id = pa.project_id
LEFT JOIN employees e ON pa.employee_id = e.employee_id
GROUP BY p.project_id, p.project_name
ORDER BY team_size DESC;

-- 41. Complex self join - Find manager's team size and compare with their salary
SELECT m.first_name || ' ' || m.last_name as manager_name,
       m.salary as manager_salary,
       COUNT(e.employee_id) as subordinate_count,
       ROUND(AVG(e.salary), 2) as avg_subordinate_salary,
       (m.salary / NULLIF(COUNT(e.employee_id), 0))::DECIMAL(10,2) as salary_per_subordinate,
       STRING_AGG(e.first_name || ' ' || e.last_name, ', ' ORDER BY e.first_name) as subordinates
FROM employees m
LEFT JOIN employees e ON m.employee_id = e.manager_id
WHERE m.employee_id IN (SELECT DISTINCT manager_id FROM employees WHERE manager_id IS NOT NULL)
GROUP BY m.employee_id, m.first_name, m.last_name, m.salary
ORDER BY subordinate_count DESC, m.salary DESC;

-- 42. Find employees in same department with salary progression
SELECT d.department_name,
       e1.first_name || ' ' || e1.last_name as emp_1,
       e1.hire_date as hire_date_1,
       e1.salary as salary_1,
       e2.first_name || ' ' || e2.last_name as emp_2,
       e2.hire_date as hire_date_2,
       e2.salary as salary_2,
       CASE 
           WHEN e1.hire_date < e2.hire_date THEN 'Seniority by hire date'
           ELSE 'Newer hire'
       END as seniority_by_date,
       CASE 
           WHEN e1.salary > e2.salary THEN 'Emp 1 earns more'
           WHEN e1.salary < e2.salary THEN 'Emp 2 earns more'
           ELSE 'Equal salary'
       END as salary_comparison
FROM employees e1
INNER JOIN employees e2 ON e1.department_id = e2.department_id 
  AND e1.employee_id < e2.employee_id
JOIN departments d ON e1.department_id = d.department_id
ORDER BY d.department_name, e1.hire_date;

-- ============================================================================
-- SECTION 17: CLEANUP (OPTIONAL - Comment out if you want to keep data)
-- ============================================================================

-- To reset and clear all data, uncomment below:
-- DELETE FROM project_assignments;
-- DELETE FROM salary_history;
-- DELETE FROM project_assignments;
-- DELETE FROM projects;
-- DELETE FROM employees;
-- DELETE FROM departments;
-- ALTER SEQUENCE employees_employee_id_seq RESTART WITH 1;
-- ALTER SEQUENCE departments_department_id_seq RESTART WITH 1;
-- ALTER SEQUENCE projects_project_id_seq RESTART WITH 1;
-- ALTER SEQUENCE project_assignments_assignment_id_seq RESTART WITH 1;
-- ALTER SEQUENCE salary_history_salary_id_seq RESTART WITH 1;
