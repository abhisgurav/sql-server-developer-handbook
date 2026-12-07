# SQL Joins in SQL Server

## 1. Introduction

A JOIN in SQL Server is used to combine rows from two or more tables based on a related column between them.

In relational databases, data is commonly distributed across multiple tables to reduce duplication and maintain relationships.

For example:

- `Employees` stores employee information.
- `Departments` stores department information.
- Both tables are connected using `DepartmentId`.

JOINs allow us to retrieve related information from these tables in a single query.

## 2. Sample Tables

### Employees

| EmployeeId | EmployeeName | DepartmentId | Salary | ManagerId |
|---:|---|---:|---:|---:|
| 1 | Amit | 1 | 60000 | NULL |
| 2 | Rahul | 1 | 45000 | 1 |
| 3 | Priya | 2 | 75000 | 1 |
| 4 | Neha | 2 | 55000 | 2 |
| 5 | Karan | 3 | 40000 | 2 |
| 6 | Sneha | NULL | 50000 | NULL |

### Departments

| DepartmentId | DepartmentName |
|---:|---|
| 1 | IT |
| 2 | HR |
| 3 | Finance |
| 4 | Marketing |

## 3. Types of SQL Joins

SQL Server supports several JOIN operations:

1. INNER JOIN
2. LEFT JOIN (LEFT OUTER JOIN)
3. RIGHT JOIN (RIGHT OUTER JOIN)
4. FULL OUTER JOIN
5. CROSS JOIN

SELF JOIN is a technique that uses a table joined to itself. It is not a separate JOIN type.

## 4. INNER JOIN

### Definition

INNER JOIN returns only the rows that have matching values in both tables based on the specified join condition.

### Syntax

```sql
SELECT columns
FROM TableA a
INNER JOIN TableB b
    ON a.CommonColumn = b.CommonColumn;
```

### Example

```sql
SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentId = d.DepartmentId;
```

### Expected Result

| EmployeeId | EmployeeName | DepartmentName |
|---:|---|---|
| 1 | Amit | IT |
| 2 | Rahul | IT |
| 3 | Priya | HR |
| 4 | Neha | HR |
| 5 | Karan | Finance |

**Important:**

- Employees without a matching department are excluded.
- Departments without employees are excluded.
- Only matching records are returned.

## 5. LEFT JOIN

### Definition

LEFT JOIN returns all rows from the left table and matching rows from the right table.

If no matching record exists in the right table, its columns contain NULL.

### Syntax

```sql
SELECT columns
FROM TableA a
LEFT JOIN TableB b
    ON a.CommonColumn = b.CommonColumn;
```

### Example

Display all departments, including departments without employees.

```sql
SELECT
    d.DepartmentId,
    d.DepartmentName,
    e.EmployeeName
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId;
```

### Expected Result

| DepartmentId | DepartmentName | EmployeeName |
|---:|---|---|
| 1 | IT | Amit |
| 1 | IT | Rahul |
| 2 | HR | Priya |
| 2 | HR | Neha |
| 3 | Finance | Karan |
| 4 | Marketing | NULL |

**Important:**

- Every department is included.
- Departments without employees are returned with NULL employee columns.
- Employees without a matching department are not included.

## 6. RIGHT JOIN

### Definition

RIGHT JOIN returns all rows from the right table and matching rows from the left table.

If no matching record exists in the left table, its columns contain NULL.

### Example

Display all employees, including employees who do not belong to a department.

```sql
SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentName
FROM Departments d
RIGHT JOIN Employees e
    ON e.DepartmentId = d.DepartmentId;
```

### Important

RIGHT JOIN can be rewritten as LEFT JOIN by swapping the table order.

Equivalent query:

```sql
SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentName
FROM Employees e
LEFT JOIN Departments d
    ON e.DepartmentId = d.DepartmentId;
```

Both queries return the same result.

In practice, LEFT JOIN is often preferred because it makes the preserved table easier to identify.

## 7. FULL OUTER JOIN

### Definition

FULL OUTER JOIN returns:

- All matching rows from both tables.
- Unmatched rows from the left table.
- Unmatched rows from the right table.

Missing values from either side are represented by NULL.

### Example

```sql
SELECT
    e.EmployeeId,
    e.EmployeeName,
    d.DepartmentId,
    d.DepartmentName
FROM Employees e
FULL OUTER JOIN Departments d
    ON e.DepartmentId = d.DepartmentId;
```

### Expected Result

| EmployeeId | EmployeeName | DepartmentId | DepartmentName |
|---:|---|---:|---|
| 1 | Amit | 1 | IT |
| 2 | Rahul | 1 | IT |
| 3 | Priya | 2 | HR |
| 4 | Neha | 2 | HR |
| 5 | Karan | 3 | Finance |
| 6 | Sneha | NULL | NULL |
| NULL | NULL | 4 | Marketing |

**Important:**

FULL OUTER JOIN preserves unmatched records from both tables.

## 8. SELF JOIN

### Definition

SELF JOIN is a technique in which a table is joined with itself.

It is useful when records in the same table have relationships with other records in that table.

A common example is an employee-manager relationship.

### Example

Display each employee along with their manager's name.

```sql
SELECT
    e.EmployeeName AS EmployeeName,
    m.EmployeeName AS ManagerName
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerId = m.EmployeeId;
```

### Explanation

- `e` represents the employee.
- `m` represents the manager.
- `e.ManagerId = m.EmployeeId` establishes the relationship.
- LEFT JOIN ensures employees without managers are also included.

**Common use cases:**

- Employee-manager hierarchy.
- Category and parent-category relationships.
- Finding related records within the same table.

## 9. CROSS JOIN

### Definition

CROSS JOIN returns the Cartesian product of two tables.

Every row from the first table is combined with every row from the second table.

### Example

```sql
SELECT
    e.EmployeeName,
    d.DepartmentName
FROM Employees e
CROSS JOIN Departments d;
```

If the first table contains 6 rows and the second contains 4 rows, the result contains:

`6 × 4 = 24 rows`

**Common use cases:**

- Generating combinations.
- Creating test data.
- Pairing all available options from two datasets.

## 10. Difference Between ON and WHERE in JOINs

### ON Clause

The ON clause specifies the condition used to match records between tables.

### WHERE Clause

The WHERE clause filters rows from the result based on specified conditions.

### Example: Condition inside ON

Requirement: Display all departments, but include only employees whose salary is greater than 50000.

```sql
SELECT
    d.DepartmentName,
    e.EmployeeName,
    e.Salary
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId
    AND e.Salary > 50000;
```

This preserves all departments, even when no employee satisfies the salary condition.

### Example: Condition inside WHERE

```sql
SELECT
    d.DepartmentName,
    e.EmployeeName,
    e.Salary
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentId = e.DepartmentId
WHERE e.Salary > 50000;
```

This filters the joined result. Departments without a qualifying employee are excluded.

**Interview takeaway:**

When using an OUTER JOIN, placing a condition in ON versus WHERE can change the result significantly.

## 11. COUNT(*) vs COUNT(Column) with LEFT JOIN

Consider this query:

```sql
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
```

For Marketing, which has no employees:

| Expression | Result |
|---|---:|
| COUNT(*) | 1 |
| COUNT(e.EmployeeId) | 0 |

**Why?**

- COUNT(*) counts every row, including the unmatched row generated by LEFT JOIN.
- COUNT(column) counts only non-NULL values in that column.

When counting matching records after an OUTER JOIN, use a non-NULL column from the related table, typically its primary key.

## 12. Practical Example: Department Salary Report

Requirement:

- Display every department.
- Calculate the employee count.
- Calculate average salary.
- Calculate total salary.
- Include departments without employees.
- Display zero instead of NULL for missing aggregate values.
- Sort by total salary in descending order.

### Query

```sql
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
```

### Concepts Used

- LEFT JOIN preserves all departments.
- COUNT(EmployeeId) counts only matching employees.
- AVG() calculates average salary.
- SUM() calculates total salary.
- COALESCE() replaces NULL with zero.
- GROUP BY creates department-level groups.
- ORDER BY sorts the final result.

## 13. JOIN Comparison

| JOIN Type | Result |
|---|---|
| INNER JOIN | Only matching records |
| LEFT JOIN | All left records and matching right records |
| RIGHT JOIN | All right records and matching left records |
| FULL OUTER JOIN | All records from both tables |
| CROSS JOIN | Every possible combination |
| SELF JOIN | A table joined with itself |

## 14. Common Interview Questions

**Q1. What is a JOIN in SQL?**

A JOIN combines rows from multiple tables based on a related column or join condition.

**Q2. What is the difference between INNER JOIN and LEFT JOIN?**

INNER JOIN returns only matching records, whereas LEFT JOIN returns every record from the left table and matching records from the right table.

**Q3. What happens when there is no matching record in a LEFT JOIN?**

Columns from the right table contain NULL for that unmatched row.

**Q4. What is the difference between LEFT JOIN and RIGHT JOIN?**

LEFT JOIN preserves all rows from the left table, whereas RIGHT JOIN preserves all rows from the right table.

**Q5. What is FULL OUTER JOIN?**

It returns matching and unmatched records from both tables.

**Q6. What is SELF JOIN?**

SELF JOIN is a technique where a table is joined with itself using aliases.

**Q7. What is CROSS JOIN?**

CROSS JOIN returns the Cartesian product of two tables.

**Q8. What is the difference between ON and WHERE?**

ON defines the join-matching condition, while WHERE filters the resulting rows.

**Q9. Why should COUNT(EmployeeId) be used instead of COUNT(*) with LEFT JOIN?**

COUNT(EmployeeId) ignores NULL employee IDs, allowing departments without employees to correctly return zero.

**Q10. Can we use multiple JOINs in one query?**

Yes. A query can join multiple related tables using different JOIN operations.

## 15. Best Practices

1. Use meaningful table aliases.
2. Prefer explicit JOIN syntax instead of comma-separated table joins.
3. Use appropriate join conditions to avoid accidental Cartesian products.
4. Use LEFT JOIN when unmatched records from the left table must be preserved.
5. Use COUNT(primary_key) when counting matching records after an OUTER JOIN.
6. Understand the difference between ON and WHERE.
7. Select only the columns required by the application.
8. Ensure join columns are indexed when appropriate and validate performance using execution plans.

## 16. Summary

SQL JOINs are essential for retrieving related information from normalized relational database tables.

Understanding how INNER, LEFT, RIGHT, FULL OUTER, CROSS, and SELF JOINs behave is important for writing accurate queries and solving real-world database problems.

A good SQL developer should understand not only JOIN syntax but also unmatched records, NULL handling, filtering, grouping, and aggregation.