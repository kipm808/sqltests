-- UPDATE setting values to NULL
UPDATE Employees SET Email = NULL WHERE EmployeeId = 101;
UPDATE Employees SET Email = 'test@example.com' WHERE EmployeeId = 102;
