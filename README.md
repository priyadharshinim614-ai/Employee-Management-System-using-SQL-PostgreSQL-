# Employee-Management-System-using-SQL-PostgreSQL-
Employee management database built with PostgreSQL. Uses joins, aggregations and CASE statements to analyse headcount, department salaries, attendance and absenteeism.

# Employee Management System using SQL (PostgreSQL)

A relational database project built in **PostgreSQL** to manage employee, department and attendance data, and to answer common HR questions using SQL.

## Business Problem

Organisations need a reliable way to track their workforce. When employee, salary and attendance records are scattered, HR teams struggle to answer basic questions about headcount, salary allocation and absenteeism. This project organises the data into related tables and uses SQL queries to answer those questions.

## Objectives

- Count employees in each department
- Calculate the salary allocated to each department
- Summarise present and absent days per employee and per department
- Identify the highest-paid employee
- List absentees on a particular date

## Database Schema

| Table         |     Key columns                                                 |
|---------------|-----------------------------------------------------------------|
| `Departments` | DepartmentID, DepartmentName                                    |
| `Employees`   | EmployeeID, FirstName, LastName, JobTitle, Salary, DepartmentID |
| `Attendance`  | EmployeeID, AttendanceDate, Status                              |

**Relationships**

- One department has many employees (`Employees.DepartmentID` → `Departments.DepartmentID`)
- One employee has many attendance records (`Attendance.EmployeeID` → `Employees.EmployeeID`)

## SQL Concepts Used

- Table creation and data insertion (`CREATE`, `INSERT`)
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions (`COUNT`, `SUM`) with `GROUP BY`
- Conditional aggregation using `CASE WHEN`
- Filtering and sorting (`WHERE`, `ORDER BY`, `LIMIT`)
- String concatenation with `CONCAT`

## Key Insights

|Department| Employees | Total salary | Present | Absent |
|----------|-----------|--------------|---------|--------|
| IT       | 2         | 105,000      | 2       | 2      |
| HR       | 2         | 90,000       | 4       | 0      |
| Finance  | 1         | 42,000       | 1       | 1      |
| Sales    | 1         | 32,000       | 2       | 0      |

- **IT** has the highest salary allocation (about 39% of the total 269,000).
- **HR** and **Sales** recorded no absences.
- Overall attendance is **75%** (9 present out of 12 records).
- The highest-paid employee is **Meena Devi**, HR Manager (60,000).
- On **2026-12-08**, two employees were absent: Karthik Raj (Finance) and Manoj K (IT).

*These results are based on a small sample dataset created for practice.*

## Sample Query

Present and absent days for each employee:

```sql
SELECT
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS PresentDays,
    SUM(CASE WHEN a.Status = 'Absent'  THEN 1 ELSE 0 END) AS AbsentDays
FROM Employees e
LEFT JOIN Attendance a
    ON e.EmployeeID = a.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY e.EmployeeID;
```

## Project Structure

```
employee_management_using_sql/
├── Business_problem.docx            # Problem statement
├── create_table.sql                 # Table creation
├── insert_query.sql                 # Sample data insertion
├── Business_Problem_Solution.sql    # Queries answering the business problem
├── Query_outputs.pdf                # Screenshots of queries and results
└── README.md
```

## How to Run

1. Install [PostgreSQL](https://www.postgresql.org/download/) and pgAdmin.
2. Create a new database:
   ```sql
   CREATE DATABASE employee_management;
   ```
3. Open the Query Tool in pgAdmin while connected to that database.
4. Run `create_table.sql` to create the tables.
5. Run `insert_query.sql` to add the sample data.
6. Run the queries in `Business_Problem_Solution.sql` one at a time.

## Tools

- **Database:** PostgreSQL
- **Interface:** pgAdmin

 
## Conclusion

This project uses PostgreSQL to analyze employee, department, salary and attendance data across six business questions. **IT has the largest share of payroll (39%) but recorded 50% attendance**, while HR and Sales recorded full attendance. The findings can support salary budgeting and attendance monitoring, though the small sample (6 employees, 2 days) means they are not long-term trends.

## AUTHOUR

-**PRIYADHARSHINI M**
