CREATE DATABASE student_management;
CREATE TABLE workers (
      worker_id    SERIAL PRIMARY KEY,
      first_name   VARCHAR(50) NOT NULL 
                   CHECK(first_name like 'A%'),
      last_name    VARCHAR(100) DEFAULT 'JAIN' UNIQUE
                   CHECK(
                    LENGTH (last_name) BETWEEN 3 AND 30
                    AND last_name ILIKE '%J%'
                    AND last_name = TRIM(last_name)
                    AND last_name !~ '[0-9]'
                    AND last_name NOT LIKE '% %'
                    AND last_name  ~ '^[A-Z]+$' 
                    AND last_name = INITCAP(last_name)));
U                    
INSERT INTO workers 
(first_name , last_name)
VALUES
('AADARSH','JAIN');      
SELECT * FROM workers;              

