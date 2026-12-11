---HOW MANY EMPLOYEES IN EACH DEPARTMENT

SELECT 
     d.DepartmentName,
	 COUNT(e.EmployeeID) AS  EmployeeCount
FROM Departments d
LEFT JOIN Employees e
       ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY Employeecount DESC;

---SALARY ALLOACATED TO EACH DEPARTMENT

SELECT 
    d.DepartmentName,
	SUM(e.salary) AS Empsalary
FROM Departments d
INNER JOIN Employees e
ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY Empsalary DESC;


---HOW MANY PRESENT AND ABSENT EMPLOYEE HAVE--

SELECT 
 e.EmployeeID,
 CONCAT(e.FirstName,' ',e.LastName) AS EmployeeName,
 SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS presentdays,
 SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) AS Absentdays
FROM Employees e
LEFT JOIN Attendance a
 ON e.EmployeeID = a.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY e.EmployeeID;


---DEPARTMENT WISE ATTENDANCE---
SELECT
    d.DepartmentName,
    SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS PresentDays,
    SUM(CASE WHEN a.Status = 'Absent' THEN 1 ELSE 0 END) AS AbsentDays
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentID = e.DepartmentID
LEFT JOIN Attendance a
    ON e.EmployeeID = a.EmployeeID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;


---DEPARTMENT WISE PRESENT AND ABSENTS---

SELECT
    d.departmentname,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS presentdays,
    SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) AS absentdays
FROM departments d
LEFT JOIN employees e
   ON d.departmentid = e.departmentid
LEFT JOIN attendance a    
   ON e.employeeid = a.employeeid
GROUP BY d.departmentid, d.departmentname
ORDER BY d.departmentid;


---HIGHEST PAID EMPLOYEEE---

SELECT
    e.employeeid,
    e.firstname,
    e.lastname,
    e.jobtitle,
    d.departmentname,
    e.salary
FROM employees e
JOIN departments d
    ON e.departmentid = d.departmentid
ORDER BY e.salary DESC
LIMIT 1;


---PARTICULAR DATE ABSENTEE---

SELECT
    e.employeeid,
    e.firstname,
    e.lastname,
    d.departmentname,
    a.attendancedate,
    a.status
FROM attendance a
JOIN employees e
    ON a.employeeid = e.employeeid
JOIN departments d
    ON e.departmentid = d.departmentid
WHERE a.status = 'Absent'
AND a.attendancedate = '2026-12-08'
ORDER BY e.employeeid;




