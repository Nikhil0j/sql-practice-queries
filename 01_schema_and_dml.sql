-- Creating normalized tables with Primary & Foreign Keys
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2) CHECK (salary > 0),
    hire_date DATE,
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Sample DML Operations
INSERT INTO Departments VALUES (1, 'Engineering'), (2, 'Analytics'), (3, 'HR');

INSERT INTO Employees VALUES 
(101, 'Aarav', 85000.00, '2024-01-15', 1, NULL),
(102, 'Diya', 72000.00, '2024-03-10', 1, 101),
(103, 'Rohan', 65000.00, '2024-05-20', 2, 101),
(104, 'Sneha', 90000.00, '2023-11-01', 2, NULL);

UPDATE Employees SET salary = salary * 1.05 WHERE dept_id = 1;
