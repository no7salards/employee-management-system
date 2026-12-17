# Employee Management System (SQL Server)

The SQL Server database behind my Employee Management System, a Windows Forms app built with C#.
It stores [employee records, departments and salaries, change this to match yours].

## What is in this repository

- `employee-system.sql`: one script that creates all the tables and adds sample data.

## Tables

| Table | What it stores |
|---|---|
| Employees | [name, job title, hire date, ...] |
| Departments | [department names] |
| [Your other table] | [what it stores] |

## How to run it

1. Open SQL Server Management Studio (SSMS).
2. Create an empty database named `[YourDatabaseName]`.
3. Open `employee-system.sql` (File, then Open, then File).
4. Make sure `[YourDatabaseName]` is the selected database, then click **Execute**.

## Example queries

```sql
-- All employees in a department
SELECT * FROM Employees WHERE DepartmentId = 1;

-- Number of employees in each department
SELECT DepartmentId, COUNT(*) AS Total
FROM Employees
GROUP BY DepartmentId;
```

## Notes

All data in this repository is made up and used for demonstration only.

## Built with

SQL Server, SQL Server Management Studio
