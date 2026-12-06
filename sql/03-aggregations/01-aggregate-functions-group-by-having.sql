/*
    SQL Server Developer Handbook
    Topic: Aggregate Functions, GROUP BY and HAVING

    Database: SQL Server
    Purpose:
    - Practice aggregate functions
    - Group records using GROUP BY
    - Filter groups using HAVING
    - Solve practical SQL interview queries

    Note:
    This script uses a temporary table (#Employees).
    It does not create or modify permanent database tables.
*/

-- =====================================================
-- 1. SETUP: CREATE TEMPORARY EMPLOYEE TABLE
-- =====================================================

IF OBJECT_ID('tempdb..#Employees') IS NOT NULL
    DROP TABLE #Employees;

CREATE TABLE #Employees
(
    EmployeeId INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DepartmentId INT NULL,
    Salary DECIMAL(10, 2) NOT NULL
);

INSERT INTO #Employees
    (EmployeeId, EmployeeName, DepartmentId, Salary)
VALUES
    (1, 'Amit', 1, 60000),
    (2, 'Rahul', 1, 45000),
    (3, 'Priya', 2, 75000),
    (4, 'Neha', 2, 55000),
    (5, 'Karan', 3, 40000),
    (6, 'Sneha', 1, 50000);

-- Verify sample data.
SELECT *
FROM #Employees;


-- =====================================================
-- 2. AGGREGATE FUNCTIONS
-- =====================================================

-- Count all employees.
SELECT COUNT(*) AS TotalEmployees
FROM #Employees;

-- Count non-NULL EmployeeId values.
SELECT COUNT(EmployeeId) AS TotalEmployees
FROM #Employees;

-- Calculate total salary.
SELECT SUM(Salary) AS TotalSalary
FROM #Employees;

-- Calculate average salary.
SELECT AVG(Salary) AS AverageSalary
FROM #Employees;

-- Find minimum and maximum salary.
SELECT
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM #Employees;

-- Count unique departments.
SELECT COUNT(DISTINCT DepartmentId) AS TotalDepartments
FROM #Employees;


-- =====================================================
-- 3. GROUP BY
-- =====================================================

-- Count employees in each department.
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM #Employees
GROUP BY DepartmentId;

-- Calculate department-wise total salary.
SELECT
    DepartmentId,
    SUM(Salary) AS TotalSalary
FROM #Employees
GROUP BY DepartmentId;

-- Calculate department-wise average salary.
SELECT
    DepartmentId,
    AVG(Salary) AS AverageSalary
FROM #Employees
GROUP BY DepartmentId;

-- Calculate multiple aggregates together.
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM #Employees
GROUP BY DepartmentId
ORDER BY DepartmentId;


-- =====================================================
-- 4. WHERE VS HAVING
-- =====================================================

-- WHERE filters individual employees before grouping.
-- Find departments with employees earning above 50000.
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM #Employees
WHERE Salary > 50000
GROUP BY DepartmentId;

-- HAVING filters groups after aggregation.
-- Find departments having more than two employees.
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM #Employees
GROUP BY DepartmentId
HAVING COUNT(*) > 2;

-- Use WHERE and HAVING together.
-- Find departments with at least two employees
-- earning more than 45000.
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM #Employees
WHERE Salary > 45000
GROUP BY DepartmentId
HAVING COUNT(*) >= 2;


-- =====================================================
-- 5. PRACTICAL INTERVIEW QUERIES
-- =====================================================

-- 5.1 Find the second-highest distinct salary.
SELECT MAX(Salary) AS SecondHighestSalary
FROM #Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM #Employees
);

-- 5.2 Find the department with the highest average salary.
SELECT TOP 1
    DepartmentId,
    AVG(Salary) AS AverageSalary
FROM #Employees
GROUP BY DepartmentId
ORDER BY AVG(Salary) DESC;

-- 5.3 Find departments whose total salary
--     exceeds the overall average employee salary.
SELECT
    DepartmentId,
    SUM(Salary) AS TotalSalary
FROM #Employees
GROUP BY DepartmentId
HAVING SUM(Salary) > (
    SELECT AVG(Salary)
    FROM #Employees
);

-- 5.4 Count employees earning between 40000 and 60000.
SELECT COUNT(*) AS TotalEmployees
FROM #Employees
WHERE Salary BETWEEN 40000 AND 60000;

-- 5.5 Find the department with the
--     second-highest distinct total salary.
WITH DepartmentTotals AS
(
    SELECT
        DepartmentId,
        SUM(Salary) AS TotalSalary
    FROM #Employees
    GROUP BY DepartmentId
)
SELECT
    DepartmentId,
    TotalSalary
FROM DepartmentTotals
WHERE TotalSalary = (
    SELECT MAX(TotalSalary)
    FROM DepartmentTotals
    WHERE TotalSalary < (
        SELECT MAX(TotalSalary)
        FROM DepartmentTotals
    )
);


-- =====================================================
-- 6. CLEANUP
-- =====================================================

DROP TABLE #Employees;

-- End of script.