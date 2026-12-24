CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);
INSERT INTO departments (department_name)
VALUES
('Sales'),
('Support'),
('Warehouse');
  
CREATE TABLE employees (
employee_id SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(150) NOT NULL UNIQUE,
phone VARCHAR(20),
bio TEXT,
job_title VARCHAR (50) NOT NULL,
salary INT NOT NULL CHECK (salary > 0),
is_active BOOLEAN NOT NULL DEFAULT TRUE,
hire_date DATE NOT NULL,
last_login TIMESTAMP,
employee_status VARCHAR(20) NOT NULL DEFAULT 'active'
CHECK (
employee_status IN ('active', 'on_leave','terminated')
), 
created_at TIMESTAMP NOT NULL DEFAULT now(),
department_id INT REFERENCES departments (department_id),
manager_id INT REFERENCES employees (employee_id)
); 

--this enter the table

INSERT INTO employees ( first_name,last_name,email,department_id, job_title, salary,hire_date )VALUES

('Priya', 'Nair', 'priya.nair@techbazaar.com', 1, 'Sales Representative', 45000,  '2026-01-01' ),

('Robert', 'Chen', 'robert.chen@techbazaar.com', 1, 'Sales Representative', 40000,  '2026-01-02'),

('Marcus', 'Webb', 'marcus.webb@techbazaar.com', 1, 'Sales Representative', 42000,  '2026-01-03' );

SELECT *
FROM employees
WHERE email IN (
    'priya.nair@techbazaar.com',
    'robert.chen@techbazaar.com',
    'marcus.webb@techbazaar.com'
);
SELECT * FROM employees;
SELECT * FROM departments;

INSERT INTO employees ( first_name,last_name,email,department_id, job_title, salary,hire_date,employee_status)VALUES

('Priya', 'Nair', 'NAMAN.nair@techbazaar.com', 1, 'Sales Representative', 45000,  '2026-01-01','on_leave' );


SELECT * FROM employees;