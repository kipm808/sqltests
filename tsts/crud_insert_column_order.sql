-- INSERT with different column order
INSERT INTO Employees (Department, LastName, FirstName, EmployeeId) VALUES ('IT', 'Evans', 'Emma', 104);
INSERT INTO Employees (FirstName, EmployeeId, Department, LastName) VALUES ('Frank', 105, 'HR', 'Foster');
