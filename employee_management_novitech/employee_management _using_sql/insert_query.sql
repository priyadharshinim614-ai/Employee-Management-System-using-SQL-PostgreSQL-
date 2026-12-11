--Departments

INSERT INTO Departments (DepartmentID, DepartmentName, Location)
VALUES
(1, 'HR', 'Chennai'),
(2, 'IT', 'Coimbatore'),
(3, 'Finance', 'Chennai'),
(4, 'Sales', 'Bengaluru');

--Employees

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Email, Phone, JobTitle,
 Salary, JoiningDate, DepartmentID)
VALUES
(101, 'Arun', 'Kumar', 'arun@example.com', '9876500001',
 'HR Executive', 30000.00, '2024-01-15', 1),
(102, 'Priya', 'Ravi', 'priya@example.com', '9876500002',
 'Software Developer', 55000.00, '2023-06-10', 2),
(103, 'Karthik', 'Raj', 'karthik@example.com', '9876500003',
 'Accountant', 42000.00, '2022-11-01', 3),
(104, 'Divya', 'S', 'divya@example.com', '9876500004',
 'Sales Executive', 32000.00, '2024-03-20', 4),
(105, 'Manoj', 'K', 'manoj@example.com', '9876500005',
 'Data Analyst', 50000.00, '2023-08-05', 2),
(106, 'Meena', 'Devi', 'meena@example.com', '9876500006',
 'HR Manager', 60000.00, '2021-04-12', 1);

 
--Attendance

INSERT INTO Attendance
(AttendanceID, EmployeeID, AttendanceDate, Status)
VALUES
(1, 101, '2026-12-08', 'Present'),
(2, 102, '2026-12-08', 'Present'),
(3, 103, '2026-12-08', 'Absent'),
(4, 104, '2026-12-08', 'Present'),
(5, 105, '2026-12-08', 'Absent'),
(6, 106, '2026-12-08', 'Present'),
(7, 101, '2026-12-09', 'Present'),
(8, 102, '2026-12-09', 'Absent'),
(9, 103, '2026-12-09', 'Present'),
(10, 104, '2026-12-09', 'Present'),
(11, 105, '2026-12-09', 'Present'),
(12, 106, '2026-12-09', 'Present');
