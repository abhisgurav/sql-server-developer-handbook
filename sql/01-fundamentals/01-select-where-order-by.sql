/*
    SQL Server Developer Handbook
    Topic: SELECT, WHERE and ORDER BY

    Purpose:
    Demonstrate basic data retrieval, filtering and sorting.

    Requirements:
    SQL Server

    Note:
    This script uses a local temporary table (#Employees).
    It does not create or modify permanent database tables.
*/

-- =============================================
-- 1. Create sample employee data
-- =============================================

CREATE TABLE #Employees
(
    EmployeeId INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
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

-- =============================================
-- 2. SELECT - Retrieve all columns
-- =============================================

SELECT *
FROM #Employees;

-- =============================================
-- 3. SELECT - Retrieve specific columns
-- =============================================

SELECT EmployeeId, EmployeeName, Salary
FROM #Employees;

-- =============================================
-- 4. WHERE - Filter salary greater than 50000
-- =============================================

SELECT EmployeeName, Salary
FROM #Employees
WHERE Salary > 50000;

-- =============================================
-- 5. WHERE - Combine conditions using AND
-- =============================================

SELECT EmployeeId, EmployeeName, DepartmentId, Salary
FROM #Employees
WHERE DepartmentId = 1
  AND Salary >= 50000;

-- =============================================
-- 6. WHERE - Combine conditions using OR
-- =============================================

SELECT EmployeeId, EmployeeName, DepartmentId
FROM #Employees
WHERE DepartmentId = 1
   OR DepartmentId = 3;

-- =============================================
-- 7. IN - Match multiple values
-- =============================================

SELECT EmployeeId, EmployeeName, DepartmentId
FROM #Employees
WHERE DepartmentId IN (1, 2);

-- =============================================
-- 8. BETWEEN - Filter an inclusive range
-- =============================================

SELECT EmployeeId, EmployeeName, Salary
FROM #Employees
WHERE Salary BETWEEN 40000 AND 60000;

-- =============================================
-- 9. LIKE - Names starting with S
-- =============================================

SELECT EmployeeName
FROM #Employees
WHERE EmployeeName LIKE 'S%';

-- =============================================
-- 10. ORDER BY - Ascending salary
-- =============================================

SELECT EmployeeName, Salary
FROM #Employees
ORDER BY Salary ASC;

-- =============================================
-- 11. ORDER BY - Descending salary
-- =============================================

SELECT EmployeeName, Salary
FROM #Employees
ORDER BY Salary DESC;

-- =============================================
-- 12. ORDER BY - Multiple columns
-- =============================================

SELECT EmployeeName, DepartmentId, Salary
FROM #Employees
ORDER BY DepartmentId ASC, Salary DESC;

-- =============================================
-- 13. Cleanup
-- =============================================

DROP TABLE #Employees;
