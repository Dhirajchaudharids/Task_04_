-- Step 1: Create a sample database
CREATE DATABASE rbac_demo;
USE rbac_demo;

-- Step 2: Create roles
CREATE ROLE admin;
CREATE ROLE editor;
CREATE ROLE viewer;

-- Step 3: Grant privileges to roles
-- Admin has full privileges on this database
GRANT ALL PRIVILEGES ON rbac_demo.* TO admin;

-- Editor can read, insert, and update but not delete/drop
GRANT SELECT, INSERT, UPDATE ON rbac_demo.* TO editor;

-- Viewer can only read data
GRANT SELECT ON rbac_demo.* TO viewer;

-- Step 4: Create some sample tables
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    role VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees (name, role, salary) VALUES
('Rahul Sharma', 'Manager', 85000.00),
('Priya Verma', 'Developer', 60000.00),
('Amit Patel', 'Intern', 20000.00);

-- Step 5: Create users
CREATE USER 'rahul'@'localhost' IDENTIFIED BY 'AdminPass123!';
CREATE USER 'priya'@'localhost' IDENTIFIED BY 'EditorPass123!';
CREATE USER 'amit'@'localhost' IDENTIFIED BY 'ViewerPass123!';

-- Step 6: Assign roles to users
GRANT admin TO 'rahul'@'localhost';
GRANT editor TO 'priya'@'localhost';
GRANT viewer TO 'amit'@'localhost';

-- Step 7: Activate default roles
SET DEFAULT ROLE ALL TO 'rahul'@'localhost';
SET DEFAULT ROLE ALL TO 'priya'@'localhost';
SET DEFAULT ROLE ALL TO 'amit'@'localhost';

-- Step 8: Apply privilege changes
FLUSH PRIVILEGES;
SELECT * FROM employees;