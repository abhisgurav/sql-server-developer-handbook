# SELECT Statement in SQL Server

## 1. Introduction

The SELECT statement is used to retrieve data from one or more tables in a relational database.

It is one of the most frequently used SQL statements in application development, reporting, and data analysis.

SQL Server supports retrieving all columns, specific columns, filtered records, and sorted results using SELECT.

## 2. Basic SELECT Syntax

```sql
SELECT column1, column2
FROM schema_name.table_name;
```

Example:

```sql
SELECT EmployeeId, EmployeeName, Salary
FROM dbo.Employees;
```

This query retrieves only the EmployeeId, EmployeeName, and Salary columns.

## 3. Selecting All Columns

The asterisk (`*`) retrieves all columns from a table.

```sql
SELECT *
FROM dbo.Employees;
```

Although SELECT * is convenient for exploration, explicitly specifying required columns is generally preferable in production application queries.

Benefits include:
- Retrieving only the required data.
- Making query requirements easier to understand.
- Reducing unnecessary data transfer.
- Avoiding unexpected dependencies when table schemas change.

## 4. WHERE Clause – Filtering Records

The WHERE clause filters rows based on specified conditions.

```sql
SELECT EmployeeName, Salary
FROM dbo.Employees
WHERE Salary > 50000;
```

This query returns employees whose salary is greater than 50,000.

### Comparison Operators

| Operator | Description |
|---|---|
| = | Equal to |
| <> | Not equal to |
| > | Greater than |
| < | Less than |
| >= | Greater than or equal to |
| <= | Less than or equal to |

### AND Operator

AND returns rows when all specified conditions are true.

```sql
SELECT *
FROM dbo.Employees
WHERE DepartmentId = 1
  AND Salary >= 50000;
```

### OR Operator

OR returns rows when at least one specified condition is true.

```sql
SELECT *
FROM dbo.Employees
WHERE DepartmentId = 1
   OR DepartmentId = 2;
```

### IN Operator

IN checks whether a value matches any value in a specified list.

```sql
SELECT *
FROM dbo.Employees
WHERE DepartmentId IN (1, 2, 3);
```

### BETWEEN Operator

BETWEEN checks whether a value falls within an inclusive range.

```sql
SELECT *
FROM dbo.Employees
WHERE Salary BETWEEN 40000 AND 60000;
```

Both boundary values are included.

### LIKE Operator

LIKE performs pattern matching on character data.

```sql
-- Names starting with S
SELECT *
FROM dbo.Employees
WHERE EmployeeName LIKE 'S%';

-- Names ending with a
SELECT *
FROM dbo.Employees
WHERE EmployeeName LIKE '%a';

-- Names containing the letter a
SELECT *
FROM dbo.Employees
WHERE EmployeeName LIKE '%a%';

-- Names with exactly five characters
SELECT *
FROM dbo.Employees
WHERE EmployeeName LIKE '_____';
```

Wildcards:

| Wildcard | Meaning |
|---|---|
| % | Zero or more characters |
| _ | Exactly one character |
| [abc] | Any one character in the specified set |
| [a-z] | Any one character in the specified range |
| [^abc] | Any one character not in the specified set |

Pattern matching and case sensitivity depend on the column's collation.

### IS NULL Operator

NULL represents an unknown or missing value.

Use IS NULL to find rows with NULL values.

```sql
SELECT *
FROM dbo.Employees
WHERE DepartmentId IS NULL;
```

Use IS NOT NULL to find rows with a non-NULL value.

```sql
SELECT *
FROM dbo.Employees
WHERE DepartmentId IS NOT NULL;
```

Do not use = NULL or <> NULL for NULL comparisons.

## 5. ORDER BY – Sorting Records

ORDER BY sorts the rows returned by a query.

### Ascending Order

```sql
SELECT EmployeeName, Salary
FROM dbo.Employees
ORDER BY Salary ASC;
```

ASC sorts values from lowest to highest.

ASC is the default sorting direction.

### Descending Order

```sql
SELECT EmployeeName, Salary
FROM dbo.Employees
ORDER BY Salary DESC;
```

DESC sorts values from highest to lowest.

### Sorting by Multiple Columns

```sql
SELECT EmployeeName, DepartmentId, Salary
FROM dbo.Employees
ORDER BY DepartmentId ASC, Salary DESC;
```

This sorts employees by department and then by salary in descending order within each department.

Without an explicit ORDER BY clause, SQL Server does not guarantee the order of returned rows.

## 6. Combining SELECT, WHERE and ORDER BY

```sql
SELECT EmployeeId, EmployeeName, Salary
FROM dbo.Employees
WHERE Salary >= 45000
ORDER BY Salary DESC;
```

This query:

1. Reads records from dbo.Employees.
2. Filters employees earning at least 45,000.
3. Returns the requested columns.
4. Sorts the results by salary from highest to lowest.

## 7. Logical Query Processing Order

A simplified logical processing order for a SELECT query is:

1. FROM – Identify the source tables.
2. WHERE – Filter rows.
3. SELECT – Determine the output expressions and columns.
4. ORDER BY – Sort the final result.

This is the logical processing order, not necessarily the physical execution order chosen by the SQL Server query optimizer.

## 8. Common Mistakes

- Using SELECT * unnecessarily in production queries.
- Forgetting to specify a table or schema.
- Using = NULL instead of IS NULL.
- Confusing AND with OR.
- Forgetting that BETWEEN includes both boundaries.
- Assuming results are sorted without ORDER BY.
- Using incorrect LIKE wildcard patterns.
- Confusing > with >= or < with <=.

## 9. Performance Considerations

- Select only the columns required by the application.
- Use appropriate filters to reduce unnecessary rows.
- Avoid applying unnecessary functions to columns in WHERE conditions when they prevent efficient index usage.
- Review execution plans for expensive queries.
- Use appropriate indexes based on query patterns and workload.
- Do not assume that adding an index always improves performance.

## 10. Interview Questions

**Q1. What is the SELECT statement?**

SELECT retrieves data from one or more database tables.

**Q2. What is the difference between WHERE and ORDER BY?**

WHERE filters rows based on conditions, while ORDER BY sorts the returned result.

**Q3. What is the difference between AND and OR?**

AND requires all conditions to be true. OR requires at least one condition to be true.

**Q4. What is the difference between IN and BETWEEN?**

IN checks membership in a list of values. BETWEEN checks whether a value falls within an inclusive range.

**Q5. What is the difference between NULL and zero?**

NULL represents missing or unknown data, whereas zero is a numeric value.

**Q6. Why should SELECT * generally be avoided in production queries?**

Selecting only required columns reduces unnecessary data retrieval and makes queries more explicit.

**Q7. Does SQL Server guarantee row order without ORDER BY?**

No. An explicit ORDER BY is required when a particular result order is needed.

## 11. Summary

SELECT, WHERE, and ORDER BY are essential SQL Server fundamentals.

Understanding column selection, filtering conditions, pattern matching, NULL handling, and sorting provides the foundation for more advanced SQL topics such as aggregation, joins, subqueries, and window functions.