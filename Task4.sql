CREATE DATABASE Employees;

USE Employees;

CREATE TABLE Employees (
	ID INTEGER PRIMARY KEY AUTO_INCREMENT,
    Name TEXT,
    Department TEXT,
    Age INTEGER,
    Salary INTEGER
);

INSERT INTO Employees (Name, Department, Age, Salary) VALUES
('Alice', 'HR', 28, 45000),
('Bob', 'Sales', 32, 55000),
('Charlie', 'Sales', 29, 48000),
('Diana', 'HR', 35, 52000),
('Ethan', 'IT', 24, 60000),
('Fiona', 'IT', 30, 62000),
('George', 'Marketing', 27, 50000);

SELECT * FROM Employees;

SELECT Name, Department FROM Employees;

SELECT * FROM Employees WHERE Department = 'IT';

SELECT * FROM Employees WHERE Department = 'IT' AND Age >25;

SELECT * FROM Employees WHERE Department = 'IT' OR Department = 'Marketing';

SELECT * FROM Employees WHERE Name LIKE '%a%';

SELECT * FROM Employees WHERE Salary BETWEEN 45000 AND 60000;

SELECT * FROM Employees ORDER BY Salary;

SELECT * FROM Employees ORDER BY Salary DESC;

SELECT * FROM Employees LIMIT 3;

SELECT * FROM Employees WHERE Department IN ('IT', 'Sales');

SELECT Name AS EmployeeName, Salary AS MonthlySalary FROM Employees;

SELECT DISTINCT Department FROM Employees;


-- ******* TASK 4 *******

SELECT Salary FROM Employees
ORDER BY Salary DESC
LIMIT 1 OFFSET 1;


SELECT Department, AVG(Salary) AS Avg_Salary
FROM Employees
GROUP BY Department
HAVING (Avg_Salary) < 51000;

SELECT Department, COUNT(*) AS Total_count
FROM Employees
GROUP BY Department
HAVING COUNT(*)>1;

SELECT COUNT(*) AS Total_Employees,
       COUNT(Salary) AS Salary_Count
FROM Employees;

 SELECT Department, Age, COUNT(*) AS Employee_count
 FROM Employees
 GROUP BY Department, Age;
 
 SELECT Department, ROUND(AVG(Salary),2) AS Rounded_salary
 FROM Employees
 GROUP BY Department;
 
 SELECT Department, MAX(Salary) AS Highest_salary
 FROM Employees
 GROUP BY Department;

 SELECT Department, MIN(Salary) AS Lowest_Salary
 FROM Employees
 GROUP BY Department;
 
 SELECT Department, SUM(Salary) AS Total_Salary
 FROM Employees
 GROUP BY Department;

SELECT Department, Avg(Salary) AS Avg_Salary, SUM(Salary) AS Total_salary
FROM Employees
GROUP BY Department;

-- Count no of unique departments
SELECT Department, COUNT(DISTINCT Department) AS Unique_department
FROM Employees
GROUP BY Department;





