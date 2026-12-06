# SQL Aggregate Functions, GROUP BY and HAVING

## 1. Introduction

Aggregate functions perform calculations across multiple rows and return a single result or one result per group.

They are commonly used in business applications for:

- Calculating total sales or revenue
- Finding average employee salaries
- Counting orders or customers
- Identifying minimum and maximum values
- Generating department-wise or category-wise reports

SQL Server provides several built-in aggregate functions.

## 2. Aggregate Functions

Consider the following `Employees` table:

| EmployeeId | EmployeeName | DepartmentId | Salary |
|---:|---|---:|---:|
| 1 | Amit | 1 | 60000 |
| 2 | Rahul | 1 | 45000 |
| 3 | Priya | 2 | 75000 |
| 4 | Neha | 2 | 55000 |
| 5 | Karan | 3 | 40000 |
| 6 | Sneha | 1 | 50000 |

### 2.1 COUNT()

Returns the number of rows or non-NULL values.

```sql
-- Count all rows.
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- Count non-NULL EmployeeId values.
SELECT COUNT(EmployeeId) AS TotalEmployees
FROM Employees;

-- Count non-NULL DepartmentId values.
SELECT COUNT(DepartmentId) AS EmployeesWithDepartment
FROM Employees;
```

**Important difference:**

- `COUNT(*)` counts all rows.
- `COUNT(column)` counts only rows where that column is not NULL.
- `COUNT(DISTINCT column)` counts unique non-NULL values.

Example:

```sql
SELECT COUNT(DISTINCT DepartmentId) AS TotalDepartments
FROM Employees;
```

### 2.2 SUM()

Returns the total of numeric values.

```sql
SELECT SUM(Salary) AS TotalSalary
FROM Employees;
```

### 2.3 AVG()

Returns the average of numeric values.

```sql
SELECT AVG(Salary) AS AverageSalary
FROM Employees;
```

`AVG()` ignores NULL values.

### 2.4 MIN() and MAX()

Return the minimum and maximum values.

```sql
SELECT
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM Employees;
```

### 2.5 Aggregate Function Summary

| Function | Purpose |
|---|---|
| `COUNT()` | Counts rows or non-NULL values |
| `SUM()` | Calculates the total |
| `AVG()` | Calculates the average |
| `MIN()` | Finds the minimum |
| `MAX()` | Finds the maximum |

## 3. GROUP BY

`GROUP BY` groups rows that have the same value in one or more columns.

It is commonly combined with aggregate functions to generate grouped reports.

### 3.1 Count Employees by Department

```sql
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentId;
```

Expected result:

| DepartmentId | TotalEmployees |
|---:|---:|
| 1 | 3 |
| 2 | 2 |
| 3 | 1 |

### 3.2 Calculate Department-wise Average Salary

```sql
SELECT
    DepartmentId,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DepartmentId;
```

### 3.3 Calculate Department-wise Total Salary

```sql
SELECT
    DepartmentId,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentId;
```

### 3.4 Multiple Aggregate Functions

You can use multiple aggregate functions in the same query.

```sql
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM Employees
GROUP BY DepartmentId;
```

### 3.5 Important GROUP BY Rule

Every selected column or expression that is not inside an aggregate function must be included in the `GROUP BY` clause.

**Incorrect:**

```sql
SELECT
    DepartmentId,
    EmployeeName,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentId;
```

This is invalid because `EmployeeName` is neither aggregated nor included in `GROUP BY`.

**Correct:**

```sql
SELECT
    DepartmentId,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentId;
```

## 4. WHERE vs HAVING

Both `WHERE` and `HAVING` filter data, but they work at different stages of query processing.

### 4.1 WHERE

`WHERE` filters individual rows before grouping.

Example: Find employees earning more than 50,000 and calculate the department-wise employee count.

```sql
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM Employees
WHERE Salary > 50000
GROUP BY DepartmentId;
```

### 4.2 HAVING

`HAVING` filters groups after aggregation.

Example: Find departments having more than two employees.

```sql
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentId
HAVING COUNT(*) > 2;
```

### 4.3 Using WHERE and HAVING Together

Example: Find departments having at least two employees earning more than 45,000.

```sql
SELECT
    DepartmentId,
    COUNT(*) AS TotalEmployees
FROM Employees
WHERE Salary > 45000
GROUP BY DepartmentId
HAVING COUNT(*) >= 2;
```

### 4.4 Difference Between WHERE and HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters grouped results |
| Applied before GROUP BY | Applied after GROUP BY |
| Cannot directly filter using aggregate results at the same query level | Commonly used with aggregate functions |
| Reduces rows before aggregation | Reduces groups after aggregation |

## 5. SQL Logical Query Processing Order

SQL query clauses are not logically processed in the same order in which they are written.

The simplified logical processing order is:

1. `FROM` – Identify the source tables.
2. `WHERE` – Filter individual rows.
3. `GROUP BY` – Form groups.
4. `HAVING` – Filter groups.
5. `SELECT` – Produce the selected expressions.
6. `ORDER BY` – Sort the final result.

Understanding this order helps explain why aggregate functions cannot normally be used directly inside the `WHERE` clause.

## 6. Practical SQL Interview Queries

### 6.1 Find the Second-Highest Salary

```sql
SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);
```

The inner query finds the highest salary. The outer query finds the maximum salary below that value.

This returns the second-highest **distinct** salary.

### 6.2 Find the Department with the Highest Average Salary

```sql
SELECT TOP 1
    DepartmentId,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DepartmentId
ORDER BY AVG(Salary) DESC;
```

`TOP 1` returns one department with the highest average salary.

If multiple departments tie for the highest average, use `TOP 1 WITH TIES` to return all tied departments.

### 6.3 Find Departments Whose Total Salary Exceeds the Overall Average Salary

```sql
SELECT
    DepartmentId,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentId
HAVING SUM(Salary) > (
    SELECT AVG(Salary)
    FROM Employees
);
```

The subquery calculates the average salary across all employees. The outer query compares each department's total salary against that value.

### 6.4 Count Employees Earning Between 40,000 and 60,000

```sql
SELECT COUNT(*) AS TotalEmployees
FROM Employees
WHERE Salary BETWEEN 40000 AND 60000;
```

`BETWEEN` includes both boundary values.

### 6.5 Find the Department with the Second-Highest Total Salary

```sql
WITH DepartmentTotals AS
(
    SELECT
        DepartmentId,
        SUM(Salary) AS TotalSalary
    FROM Employees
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
```

**Explanation:**

1. The CTE calculates the total salary for each department.
2. The innermost query finds the highest department total.
3. The middle query finds the maximum total below the highest.
4. The outer query returns the department matching that second-highest total.

This returns all departments tied at the second-highest distinct total.

## 7. Common Mistakes

1. Selecting a non-aggregated column without including it in `GROUP BY`.
2. Using `WHERE` to filter aggregate results.
3. Using `HAVING` when ordinary row filtering with `WHERE` is sufficient.
4. Forgetting that `COUNT(column)` ignores NULL values.
5. Assuming `BETWEEN` excludes its boundary values.
6. Confusing the second row with the second-highest distinct value.
7. Forgetting to consider ties when using `TOP 1`.

## 8. Interview Preparation Checklist

- [ ] Explain aggregate functions.
- [ ] Differentiate `COUNT(*)` and `COUNT(column)`.
- [ ] Explain `GROUP BY` with examples.
- [ ] Explain why selected non-aggregated columns must be grouped.
- [ ] Differentiate `WHERE` and `HAVING`.
- [ ] Explain SQL logical query processing order.
- [ ] Find the second-highest salary.
- [ ] Find the department with the highest average salary.
- [ ] Find the second-highest department salary total.
- [ ] Handle ties in ranking-style queries.

## 9. Summary

Aggregate functions summarize data, while `GROUP BY` organizes rows into groups for grouped calculations.

`WHERE` filters rows before aggregation, and `HAVING` filters groups after aggregation.

These concepts are essential for reporting, data analysis, SQL interview questions, and real-world database development.