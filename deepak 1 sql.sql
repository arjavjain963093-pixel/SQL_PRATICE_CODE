-- SQLBook: Code

-- SQLBook: Code
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);
INSERT INTO departments (department_name)
VALUES
('Sales'),
('Support'),
('Warehouse');
  SELECT * FROM departments;
--   DELETE FROM departments
--   WHERE department_id = 2;
--   UPDATE employees
--   SET department_id =2
--   WHERE department_id=1;
  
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


INSERT INTO employees ( first_name,last_name,email,department_id, job_title, salary,hire_date )VALUES

('Priya', 'Nair', 'priya.nair@techbazaar.com', 1, 'Sales Representative', 45000,  '2026-01-01' ),

('Robert', 'Chen', 'robert.chen@techbazaar.com', 1, 'Sales Representative', 40000,  '2026-01-02'),

('Marcus', 'Webb', 'marcus.webb@techbazaar.com', 1, 'Sales Representative', 42000,  '2026-01-03' );

SELECT * FROM employees







CREATE TABLE categories (
    category_id  SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE,
    description TEXT
);

CREATE TABLE products (
    product_id  SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK(price>1000),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >=0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATE NOT NULL DEFAULT CURRENT_DATE

);

CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone  VARCHAR(15),
    city VARCHAR (20),
    country VARCHAR(30) NOT NULL DEFAULT 'USA',
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_point INT NOT NULL DEFAULT 0,
    referred_by INT REFERENCES customers(customer_id)
    
    );
CREATE TABLE orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'pending'
                        CHECK (status IN ('pending','processing', 'completed','cancelled','refund')),
    shipping_city VARCHAR(50),
    notes          TEXT                         
) ;

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id      INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id    INT NOT NULL REFERENCES products(product_id),
    quantity      INT NOT NULL CHECK (quantity>0),
    unit_price    NUMERIC(10,2) NOT NULL CHECK (unit_price>0)  
);
SELECT * FROM orders;
SELECT * FROM products;
INSERT INTO order_items
(order_id,product_id,quantity,unit_price)
VALUES
('2','3','10','3000'),
('3','4','9','5000'),
('5','4','45','4533');

CREATE TABLE payments(
    payment_id    SERIAL PRIMARY KEY,
    order_id      INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR (20)NOT NULL 
                   CHECK (payment_method IN ('credit_card','debit_card','paypal')),
    status          VARCHAR(20) NOT NULL DEFAULT  'success'
                    CHECK (status IN ('success','failed','refunded'))               

);
INSERT INTO order_items
(order_id,product_id,quantity,unit_price)
VALUES
('1','3','5','50000'),
('1','4','10','25000'),
('2','3','55','10000');
SELECT * FROM orders;
SELECT * FROM order_items
WHERE order_id = 1;
DELETE FROM orders
WHERE order_id =1;

  
INSERT INTO customers(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES
  (  'MAYANK','JAIN','DEEPAKJAIN@GAMIL.COM','5938457969','DAMOHA','USA' );

  
INSERT INTO customers(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES
  (  'MAtANK','JAIN','DhdhdKJAIN@GAMIL.COM','5938457969','DAMOHA','USA' );
SELECT * FROM customers;

INSERT INTO categories(
    category_name,
    description
)
VALUES
  (  'eletronics','tech products'),
  ('dairy','dairy_product'),
  ('clothing','clothers description')
  ('myself','deepak');

  SELECT * FROM categories;
INSERT INTO products(

    product_name,
    price,
    stock_quantity,
    is_active,
    category_id

)

VALUES
('MOBILE','50000','10','TRUE','1'),
('LAPTOP','100000','5','TRUE','1'),
('P.C','850000','5','FALSE','1');
SELECT * FROM products;
-- ALTER TABLE products
--     ADD COLUMN email VARCHAR(50) ;
-- UPDATE products
-- SET email = 'product@gmail.com';
-- ALTER TABLE products
-- ALTER COLUMN email SET NOT NULL;
-- ALTER TABLE products
-- ADD COLUMN email VARCHAR(100) NOT NULL DEFAULT 'unknown@gmail.com';

UPDATE products
SET stock_quantity =15
WHERE product_id = 2;
UPDATE products
SET is_active = TRUE 
WHERE product_id= 4;
UPDATE products
SET price = price*20;
-- WHERE product_id=4;
DELETE FROM products
WHERE product_id=2;

-- SQLBook: Code
SELECT * FROM products;
INSERT INTO orders(
   
    order_date,
    status,
    shipping_city,
    notes,
    customer_id,
    employee_id
)
VALUES
( CURRENT_DATE,'processing','DELHI','HANDLE WITH CARE',1,5),
(CURRENT_DATE,'pending','SAGUAR','FASTLY DELVERY',3,6);

INSERT INTO orders(
     order_date,
    status,
    shipping_city,
    notes,
    customer_id,
    employee_id
)
VALUES
(CURRENT_DATE,'processing','mumbai','check the order in last time,',1,6),
(CURRENT_DATE,'pending','jabalpur','SAFLY DELVERD',3,9);
SELECT * FROM orders;
SELECT *
FROM  orders AS O
JOIN employees AS e ON e.employee_id = o.employee_id ;
SELECT * FROM employees
ORDER BY employee_id;
SELECT * FROM orders
UPDATE  orders
SET employee_id = NULL
WHERE order_id = 5;
SELECT * FROM orders;






SELECT employee_id, first_name, last_name
FROM employees;
INSERT INTO customers(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES

  (  'DEEPAK','JAIN','ARJAV963093@GMAIL.COM', '9630934798','SAGAR','INDIA');

UPDATE products
SET category_id = 2
WHERE product_id=3;
SELECT * FROM products;
SELECT *
FROM products
WHERE price >=2000 OR
stock_quantity = 0 ;
SELECT * FROM products
WHERE NOT is_active;
SELECT * FROM products
WHERE price>2500 AND price < 25000000;
SELECT * FROM categories;
SELECT * FROM products;
UPDATE products
SET product_name = ' mouse wireless'
WHERE pro
WHERE product_name LIKE '%wireless%';
SELECT * FROM customers;
UPDATE customers
SET phone = NULL
WHERE customer_id =2;
SELECT * FROM orders;
SELECT * FROM employees;
UPDATE employees
SET employee_id = NULL
WHERE employee_id = 9;
SELECT *
FROM orders AS o
INNER JOIN employees AS e ON o.employee_id = e.employee_id;
SELECT o.status,
o.order_id,
 o.employee_id,
e.email,
e.first_name,
e.employee_id
FROM orders AS o FULL OUTER JOIN

employees AS e ON o.employee_id = e.employee_id;
SELECT * FROM departments;
SELECT *
FROM  employees AS e  CROSS JOIN
  departments AS d  ;
SELECT * FROM customers;  
SELECT * FROM orders;
SELECT * FROM employees;
SELECT 
o.customer_id,
o.shipping_city,
c.customer_id,
c.first_name,
c.email
FROM  orders  AS o CROSS  JOIN
customers AS c ;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM  products;
SELECT * FROM categories;
SELECT * FROM customers;
-- most expensive join in table
SELECT COUNT(*) ,
       COUNT(quantity)   
FROM order_items;
UPDATE customers
SET first_name = 'MAYANK'
WHERE customer_id = '4';
SELECT COUNT (DISTINCT first_name) FROM customers;
SELECT COUNT(*),
       COUNT(phone) AS THIS_IS_TOTAL_PHONE_NUMBER
        FROM customers;

SELECT
o.order_id,
o.status,
oi.product_id,
oi.unit_price,
P.product_name,
P.price,
c.category_name,
cu.first_name,
cu.last_name
FROM orders AS o FULL OUTER JOIN
order_items AS oi ON oi.order_id=o.order_id
FULL OUTER JOIN products AS P ON P.product_id = oi.product_id
FULL OUTER JOIN categories AS c ON c.category_id=P.category_id
CROSS JOIN customers AS cu; 

SELECT 
   emp.first_name as "EMPLOYEE FIRST NAME",
   emp.last_name as " EMPLOYEE LASY NAME",
   manager_tbl.first_name as "ds",
   manager_tbl.last_name as "dsdg"
   FROM employees as emp
LEFT JOIN employees as manager_tbl ON emp.manager_id = manager_tbl.employee_id;   
SELECT COUNT(*) as total_employees
FROM employees; 
SELECT * FROM items;
SELECT 


SUM(quantity * unit_price) AS TOTAL_PROFIT
FROM order_items;
SELECT  AVG(unit_price) FROM order_items;
SELECT * FROM order_items ORDER BY unit_price ASC LIMIT 4;
SELECT MAX(unit_price) AS MAXMIUM_PRICE,MIN(unit_price) AS MINIMUM_PRICE FROM order_items;

SELECT COUNT(order_id) as order_id_total FROM order_items;
SELECT SUM(quantity* unit_price) AS TOTAL_SUM_OF
_AVREAGE FROM order_items;
SELECT MAX(unit_price)AS MAXIMUM_PRICE ,MIN(unit_price) AS MINIMUM_PRICE FROM order_items;
SELECT AVG(unit_price) FROM order_items;
SELECT COUNT(*) as product_count FROM products;
SELECT category_id, COUNT(* ) FROM products
GROUP BY category_id;
SELECT * FROM items;
SELECT classes_id ,COUNT(*)
FROM items
GROUP BY classes_id
HAVING COUNT(*) >=2;
SELECT * FROM departments;
    SELECT * FROM employees;
SELECT department_id,COUNT(*),SUM(salary)
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(* )>2  OR SUM(salary) >=5280000;
UPDATE orders
SET status = 'completed'
WHERE order_id = '3';
SELECT * FROM customers;
SELECT * FROM orders;
SELECT o.order_date ,o.status
 FROM customers as c LEFT JOIN orders as o
 ON o.customer_id = c.customer_id
 WHERE o.status = 'completed';

SELECT * FROM customers;
SELECT * FROM orders;
SELECT 
o.order_id,
c.customer_id,
c.first_name,
c.last_name ,
o.status
FROM customers AS c
INNER JOIN orders AS o
ON o.customer_id = c.customer_id;

  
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


INSERT INTO employees ( first_name,last_name,email,department_id, job_title, salary,hire_date )VALUES

('Priya', 'Nair', 'priya.nair@techbazaar.com', 1, 'Sales Representative', 45000,  '2026-01-01' ),

('Robert', 'Chen', 'robert.chen@techbazaar.com', 1, 'Sales Representative', 40000,  '2026-01-02'),

('Marcus', 'Webb', 'marcus.webb@techbazaar.com', 1, 'Sales Representative', 42000,  '2026-01-03' );

SELECT * FROM employees
CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone  VARCHAR(15),
    city VARCHAR (20),
    country VARCHAR(30) NOT NULL DEFAULT 'USA',
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_point INT NOT NULL DEFAULT 0,
    referred_by INT REFERENCES customers(customer_id)
    
    );
     
INSERT INTO customers(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES
  (  'MAYANK','JAIN','DEEPAKJAIN@GAMIL.COM','5938457969','DAMOHA','USA' );
  CREATE TABLE orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'pending'
                        CHECK (status IN ('pending','processing', 'completed','cancelled','refund')),
    shipping_city VARCHAR(50),
    notes          TEXT                         
) ;

SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM order_items;
-- solve fist problem
SELECT c.first_name ,o.customer_id, COUNT(order_id) as total_order
FROM customers AS c LEFT JOIN orders AS o 
ON c.customer_id = o.customer_id
GROUP BY o.customer_id , c.first_name
HAVING count(order_id)>1;
ORDER BY o.customer_id;






-- second problem solve
SELECT e.first_name ,o.order_id,o.employee_id,e.employee_id
FROM employees AS e INNER JOIN orders as o ON
o.employee_id = e.employee_id;

SELECT 
c.customer_id,
o.customer_id,
c.first_name,
o.order_id,
e.first_name,
e.employee_id,
o.employee_id
FROM customers as c LEFT JOIN 
orders as o on o.customer_id = c.customer_id
LEFT JOIN employees AS e ON 
e.employee_id = o.employee_id;
 ALTER
 SELECT * FROM employees;
SELECT employee_id, COUNT(*)
FROM orders
GROUP BY employee_id; 

SELECT c.first_name AS CUSTOMER_NAME
, o.order_id
, e.first_name AS EMPLOYEE_NAME FROM 
customers as c
LEFT JOIN orders as o 
ON o.customer_id = c.customer_id
LEFT  JOIN employees as e
ON e.employee_id = o.employee_id
WHERE o.status = 'pending'
;

-- AUN CONTUSMER NE KITNE ORDER KIYE HI

SELECT c.first_name as custmor_name,
COUNT(o.order_id) as total_order
FROM customers as c 
LEFT JOIN orders as o ON
o.customer_id = c.customer_id
GROUP BY c.customer_id;

SELECT e.first_name as employee_name,
count(order_id)as total_order
FROM orders as o LEFT JOIN
employees as e ON
e.employee_id = o.employee_id
GROUP BY e.employee_id;
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM order_items;
SELECT c.first_name as customer_name,
COUNT(order_id) as total_order
FROM customers as c LEFT JOIN
orders as o ON o.customer_id = c.customer_id
GROUP BY c.customer_id ,c.first_name
ORDER BY COUNT(order_id) DESC
LIMIT 1;
-- is employee ka naam bataye jomone 2 se jayda order ko handle kiya ho 

SELECT e.first_name as employee_name,
count(o.order_id) AS TOTAL_ORDERS
FROM employees AS e LEFT JOIN
 orders AS o ON o.employee_id = e.employee_id
GROUP BY e.employee_id
HAVING COUNT(o.order_id) >= 2
ORDER BY total_orders DESC
-- Un employees ka naam aur salary nikaliye jinki salary average employee salary se zyada hai
-- aur jinhone kam se kam ek order handle kiya hai.

SELECT COUNT(employee_id) FROM employees

SELECT  e.salary,
e.first_name as employee_name,
COUNT(o.order_id) as total_order
FROM employees as e LEFT JOIN
orders as o ON o.employee_id =  e.employee_id

GROUP BY e.employee_id ,e.salary,e.first_name
HAVING e.salary >(SELECT  AVG(salary) FROM employees) AND COUNT(o.order_id) >1
ORDER BY total_order DESC;
SELECT
    e.first_name AS employee_name,
    e.salary
FROM employees AS e
WHERE e.salary > (
    SELECT AVG(salary)
    FROM employees
)
AND EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.employee_id = e.employee_id
);


-- Har customer ka naam aur uska total spending nikaliye.
-- Un customers ko nikaliye jinka total spending average customer spending se zyada hai.
SELCET 
SELECT c.first_name as customer_name,
SUM(oi.unit_price * oi.quantity) as total_spend,
COUNT(DISTINCT o.order_id) AS TOTAL_NUMBER
FROM customers AS c LEFT JOIN 
orders AS o ON o.customer_id = c.customer_id
 LEFT JOIN order_items AS oi ON  o.order_id = oi.order_id
 GROUP BY o.customer_id ,c.first_name

-- Har employee ke through handle kiye gaye orders ki total sales nikaliye aur sabse zyada sales wale employee ko dikhaiye.

SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM order_items;

SELECT e.employee_id ,e.first_name,COUNT(o.order_id) AS "TOTAL_ORDER",
SUM(oi.quantity * oi.unit_price) as "TOTAL_SPEND"
FROM 
employees as e LEFT JOIN 
orders as o ON o.employee_id = e.employee_id
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id 
-- WHERE o.status = 'completed'
GROUP BY e.employee_id ,e.first_name
ORDER BY "TOTAL_SPEND"
LIMIT 1;


-- Un customers ke naam aur city nikaliye jinhone
--  2 ya usse zyada orders kiye hain, lekin unke orders
--  mein kam se kam ek delivered order bhi hona chahiye.