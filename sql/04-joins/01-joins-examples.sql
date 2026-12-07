/*
    SQL Server Developer Handbook
    Topic: SQL JOINs
    File: 01-joins-examples.sql

    Covers:
    1. Sample database tables
    2. INNER JOIN
    3. LEFT JOIN
    4. RIGHT JOIN
    5. FULL OUTER JOIN
    6. SELF JOIN
    7. CROSS JOIN
    8. ON vs WHERE
    9. COUNT(*) vs COUNT(column)
    10. Department salary report
*/

-- =============================================
-- 1. CREATE SAMPLE TABLES
-- =============================================

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments
(
    DepartmentId INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE Employees
(
    EmployeeId INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DepartmentId INT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    ManagerId INT NULL,

    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentId)
        REFERENCES Departments(DepartmentId),

    CONSTRAINT FK_Employees_Manager
        FOREIGN KEY (ManagerId)
        REFERENCES Employees(EmployeeId)
);

-- =============================================
-- 2. INSERT SAMPLE DATA
-- =============================================

INSERT INTO Departments (DepartmentId, DepartmentName)
VALUES
    (1, 'IT'),
    (2, 'HR'),
    (3, 'Finance'),
    (4, 'Marketing');

INSERT INTO Employees
    (EmployeeId, EmployeeName, DepartmentId, Salary, ManagerId)
VALUES
    (1, 'Amit', 1, 60000, NULL),
    (2, 'Rahul', 1, 45000, 1),
    (3, 'Priya', 2, 75000, 1),
    (4, 'Neha', 2, 55000, 2),
    (5, 'Karan', 3, 40000, 2),
    (6, 'Sneha', NULL, 50000, NULL);

-- View sample data

SELECT * FROM Departments;
SELECT * FROM Employees;


-- =============================================
-- 3. INNER JOIN
-- Returns only matching records from both tables.
-- =============================================

SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentId = d.DepartmentId;


-- =============================================
-- 4. LEFT JOIN
-- Returns all departments, including those
-- without matching employees.
-- =============================================

SELECT
    d.DepartmentId,
    d.DepartmentName,
    e.EmployeeName
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId;


-- =============================================
-- 5. RIGHT JOIN
-- Returns all employees, including those
-- without matching departments.
-- =============================================

SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentName
FROM Departments d
RIGHT JOIN Employees e
    ON e.DepartmentId = d.DepartmentId;


-- =============================================
-- 6. FULL OUTER JOIN
-- Returns all matching and unmatched records
-- from both tables.
-- =============================================

SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentId,
    d.DepartmentName
FROM Employees e
FULL OUTER JOIN Departments d
    ON e.DepartmentId = d.DepartmentId;


-- =============================================
-- 7. SELF JOIN
-- Display employees and their managers.
-- =============================================

SELECT
    e.EmployeeName AS EmployeeName,
    m.EmployeeName AS ManagerName
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerId = m.EmployeeId;


-- =============================================
-- 8. CROSS JOIN
-- Returns every possible combination.
-- =============================================

SELECT
    e.EmployeeName,
    d.DepartmentName
FROM Employees e
CROSS JOIN Departments d;


-- =============================================
-- 9. ON VS WHERE
-- ON filters matching employees while preserving
-- all departments.
-- =============================================

SELECT
    d.DepartmentName,
    e.EmployeeName,
    e.Salary
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId
    AND e.Salary > 50000;


-- WHERE filters the final joined result.
-- Departments without qualifying employees
-- will not appear.

SELECT
    d.DepartmentName,
    e.EmployeeName,
    e.Salary
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId
WHERE e.Salary > 50000;


-- =============================================
-- 10. COUNT(*) VS COUNT(EmployeeId)
-- =============================================

SELECT
    d.DepartmentName,
    COUNT(*) AS TotalRows,
    COUNT(e.EmployeeId) AS TotalEmployees
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName;


-- =============================================
-- 11. DEPARTMENT SALARY REPORT
-- Includes departments without employees.
-- =============================================

SELECT
    d.DepartmentName,
    COUNT(e.EmployeeId) AS TotalEmployees,
    COALESCE(AVG(e.Salary), 0) AS AverageSalary,
    COALESCE(SUM(e.Salary), 0) AS TotalSalary
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName
ORDER BY
    TotalSalary DESC;


-- =============================================
-- 12. INTERVIEW PRACTICE
-- Display employees earning more than 50000
-- with their department names.
-- =============================================

SELECT
    e.EmployeeName,
    e.Salary,
    d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentId = d.DepartmentId
WHERE e.Salary > 50000
ORDER BY e.Salary DESC;


-- =============================================
-- END OF SQL JOIN EXAMPLES
-- =============================================