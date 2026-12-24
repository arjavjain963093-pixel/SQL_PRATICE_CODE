CREATE TABLE  mcustomers(
customer_id    SERIAL PRIMARY KEY ,  
customer_name  VARCHAR UNIQUE NOT NULL,
last_name      VARCHAR DEFAULT 'JAIN',
email_id       VARCHAR NOT NULL,
phone_no       VARCHAR CHECK (phone_no ~ '^[0-9]{10}$'),
is_active      BOOLEAN DEFAULT 'TRUE',
created_at    TIMESTAMP DEFAULT NOW()
);

--  table insert in 1 ;
INSERT INTO mcustomers 
 ( customer_name, last_name, email_id, phone_no)
VALUES 
('DEEPAK ','JAIN','DEEPAK_JAIN@GMAIL.COM','9630934234'),
('MAYANK','JAIN','MAYANK_JAIN@GMAIL.COM','3524352545'),
('PRIYANSHU','JAIN','PRIYANSHU@GMAIL.COM','4353334254'),
('AAGAM','JAIN','AAGAM@GMAIL.COM','6543534667');

SELECT * FROM mcustomers;
UPDATE customers
SET customer_name = 'ARJAV'
WHERE customer_id  = 1 ;
SELECT * FROM customers;
CREATE TABLE  restaurants(
restaurants_id   SERIAL PRIMARY KEY NOT NULL,
restaurants_name VARCHAR DEFAULT 'WEEDING CROWN',
location         VARCHAR CHECK(location Ilike 'M%'),
restaurants_ownear VARCHAR DEFAULT 'MR. DEEPAK_JAIN'
);
-- second table insert
INSERT INTO restaurants
(restaurants_name ,location ,restaurants_ownear )
VALUES
('FODD PLAZA','MATHURA','PRATHAM JAIN'),
('VEGSPICY FOOD','MUMBAI','DEEPAK_JAIN'),
('SPICY BEST FOOD','MORENA','AAGAM_JAIN'),
('ROYAL CHICKEN','MELHI','MAYANK_JAIN');
SELECT * FROM restaurants;

-- THIRD TABLE IN INSERT;

CREATE TABLE menu(
menu_id        SERIAL PRIMARY KEY,
item_name      VARCHAR CHECK(item_name ILIKE '%M%'),
price          NUMERIC(10,2) NOT NULL UNIQUE
               CHECK(price > 0),
category       VARCHAR NOT NULL CHECK(category IN ('fast_food','nonveg','veg')),
status         VARCHAR DEFAULT 'is_active'
               CHECK(status IN ('no_present','not_aviabale')),
created_at     TIMESTAMP DEFAULT NOW(),               
is_available   BOOLEAN DEFAULT TRUE          );
ALTER TABLE menu
DROP CONSTRAINT menu_status_check;

ALTER TABLE menu
ADD CONSTRAINT menu_status_check
CHECK(status IN ('is_active','not_present','not_available'));

-- THIRD TABLE IN INSERT;
INSERT INTO menu
(item_name ,price ,category)
VALUES 
('mchowmein','300','fast_food'),
('momos','400','nonveg'),
('manchurian','200','fast_food'),
('masala_dosa','500','fast_food');

SELECT * FROM menu;


-- ALTER TABLE menu
-- ADD COLUMN restaurants_id INT;
-- ALTER TABLE menu
-- ADD CONSTRAINT fk_restaurants
-- FOREIGN KEY (restaurants_id)
-- REFERENCES restaurants(restaurants_id);

CREATE TABLE eorders(
 orders_id     SERIAL PRIMARY KEY,

 order_name   VARCHAR DEFAULT 'nonveg',
 order_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 customer_id  INT REFERENCES customers(customer_id)  
);

-- fourth table are create
INSERT INTO eorders
(order_name)
VALUES
('momos'),
('manchurian'),
('masala_dosa'),
('mchowmein');
SELECT * FROM eorders;


CREATE TABLE eorders_item(
orders_item SERIAL PRIMARY KEY,
unit_price  NUMERIC  NOT NULL UNIQUE
            CHECK( unit_price > 100),
stock       INT NOT NULL UNIQUE DEFAULT '10',
orders_id INT REFERENCES eorders(orders_id),
menu_id   INT REFERENCES menu (menu_id)              
);

--  FIFTH TABLE

INSERT INTO eorders_item  
(unit_price , stock)
VALUES
('500','4'),
('400','3'),
('200','6'),
('700','7');
SELECT * FROM eorders_item;
CREATE TABLE epayments(
payments_id    SERIAL PRIMARY KEY,
payments_date  TIMESTAMP DEFAULT NOW(),
status         VARCHAR DEFAULT 'PENDING'
               CHECK(status IN ('pending','complete','refund')),
payments_amount NUMERIC(10,2) NOT NULL ,
payments_method VARCHAR(10) NOT NULL DEFAULT 'UPI'
                CHECK(payments_method IN ('UPI','CASH','CREDIT_CARD')),
orders_id INT REFERENCES eorders(orders_id)                               
);

-- create table number 6
INSERT INTO epayments
(payments_amount , payments_method, status)
VALUES
('500','CASH','complete'),
('700','UPI','refund'),
('800','CASH','pending'),
('1500','UPI','pending');

SELECT * FROM epayments;
CREATE TABLE delivery (
  delivery_id         SERIAL PRIMARY KEY ,
  delivery_addresh    TEXT NOT NULL UNIQUE DEFAULT 'saguar',
  delivery_time       TIME DEFAULT CURRENT_TIME,
  delivery_status     VARCHAR NOT NULL DEFAULT 'complete',
  orders_id           INT  REFERENCES eorders(orders_id)
);
-- COLUMN PRATICE



--LAST TABLE IN  PROJECT

INSERT INTO delivery
(delivery_addresh,delivery_status,orders_id)
VALUES
('SAGAUR','pending','1'),
('jabalpur','complete','2'),
('lalitpur','process','3'),
('mathura','complete','2');
SELECT * FROM epayments;
 ALTER TABLE payments
 ADD COLUMN email VARCHAR(20);


 select * from products;
 select category_id ,COUNT(*) as totalproduct FROM products
 GROUP BY category_id;
select * from mcustomers;
UPDATE eorders
SET customer_id = '3'
WHERE ORDERS_ID = '4';
SELECT customer_id   FROM eorders ORDER BY             
SELECT *
FROM eorders
ORDER BY customer_id ASC;
SELECT 
o.order_id,
o.customer_id,
o.order_name,
c.customer_name
FROM customers AS c 
INNER JOIN
SELECT SUM(customer_id) FROM mcustomers;
SELECT category_id , is_active, COUNT(*)AS NUMBERS FROM products
GROUP BY category_id,is_active;
SELECT P.category_id ,c.category_name,COUNT(*)
FROM products as p  
LEFT JOIN categories as c ON c.category_id = p.category_id
GROUP BY P.category_id,c.category_name;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM
customers AS c LEFT JOIN
orders AS o ON o.customer_id = c.customer_id
WHERE o.status = 'pending';

SELECT * FROM customers
WHERE customer_id IN( 
    SELECT customer_id FROM orders WHERE status ='pending');
 
SELECT * FROM items;
SELECT AVG(per_items_price) FROM items
HAVING AVG(per_items_price)< per_items_price;
CREATE TABLE  mcustomers(
customer_id    SERIAL PRIMARY KEY ,  
customer_name  VARCHAR UNIQUE NOT NULL,
last_name      VARCHAR DEFAULT 'JAIN',
email_id       VARCHAR NOT NULL,
phone_no       VARCHAR CHECK (phone_no ~ '^[0-9]{10}$'),
is_active      BOOLEAN DEFAULT 'TRUE',
created_at    TIMESTAMP DEFAULT NOW()
);

--  table insert in 1 ;
INSERT INTO mcustomers 
 ( customer_name, last_name, email_id, phone_no)
VALUES 
('DEEPAK ','JAIN','DEEPAK_JAIN@GMAIL.COM','9630934234'),
('MAYANK','JAIN','MAYANK_JAIN@GMAIL.COM','3524352545'),
('PRIYANSHU','JAIN','PRIYANSHU@GMAIL.COM','4353334254'),
('AAGAM','JAIN','AAGAM@GMAIL.COM','6543534667');

SELECT * FROM mcustomers;
UPDATE customers
SET customer_name = 'ARJAV'
WHERE customer_id  = 1 ;
SELECT * FROM customers;
CREATE TABLE  restaurants(
restaurants_id   SERIAL PRIMARY KEY NOT NULL,
restaurants_name VARCHAR DEFAULT 'WEEDING CROWN',
location         VARCHAR CHECK(location Ilike 'M%'),
restaurants_ownear VARCHAR DEFAULT 'MR. DEEPAK_JAIN'
);
-- second table insert
INSERT INTO restaurants
(restaurants_name ,location ,restaurants_ownear )
VALUES
('FODD PLAZA','MATHURA','PRATHAM JAIN'),
('VEGSPICY FOOD','MUMBAI','DEEPAK_JAIN'),
('SPICY BEST FOOD','MORENA','AAGAM_JAIN'),
('ROYAL CHICKEN','MELHI','MAYANK_JAIN');
SELECT * FROM restaurants;

-- THIRD TABLE IN INSERT;

CREATE TABLE menu(
menu_id        SERIAL PRIMARY KEY,
item_name      VARCHAR CHECK(item_name ILIKE '%M%'),
price          NUMERIC(10,2) NOT NULL UNIQUE
               CHECK(price > 0),
category       VARCHAR NOT NULL CHECK(category IN ('fast_food','nonveg','veg')),
status         VARCHAR DEFAULT 'is_active'
               CHECK(status IN ('no_present','not_aviabale')),
created_at     TIMESTAMP DEFAULT NOW(),               
is_available   BOOLEAN DEFAULT TRUE          );
ALTER TABLE menu
DROP CONSTRAINT menu_status_check;

ALTER TABLE menu
ADD CONSTRAINT menu_status_check
CHECK(status IN ('is_active','not_present','not_available'));

-- THIRD TABLE IN INSERT;
INSERT INTO menu
(item_name ,price ,category)
VALUES 
('mchowmein','300','fast_food'),
('momos','400','nonveg'),
('manchurian','200','fast_food'),
('masala_dosa','500','fast_food');

SELECT * FROM menu;


-- ALTER TABLE menu
-- ADD COLUMN restaurants_id INT;
-- ALTER TABLE menu
-- ADD CONSTRAINT fk_restaurants
-- FOREIGN KEY (restaurants_id)
-- REFERENCES restaurants(restaurants_id);

CREATE TABLE eorders(
 orders_id     SERIAL PRIMARY KEY,

 order_name   VARCHAR DEFAULT 'nonveg',
 order_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 customer_id  INT REFERENCES customers(customer_id)  
);

-- fourth table are create
INSERT INTO eorders
(order_name)
VALUES
('momos'),
('manchurian'),
('masala_dosa'),
('mchowmein');
SELECT * FROM eorders;


CREATE TABLE eorders_item(
orders_item SERIAL PRIMARY KEY,
unit_price  NUMERIC  NOT NULL UNIQUE
            CHECK( unit_price > 100),
stock       INT NOT NULL UNIQUE DEFAULT '10',
orders_id INT REFERENCES eorders(orders_id),
menu_id   INT REFERENCES menu (menu_id)              
);

--  FIFTH TABLE

INSERT INTO eorders_item  
(unit_price , stock)
VALUES
('500','4'),
('400','3'),
('200','6'),
('700','7');
SELECT * FROM eorders_item;
CREATE TABLE epayments(
payments_id    SERIAL PRIMARY KEY,
payments_date  TIMESTAMP DEFAULT NOW(),
status         VARCHAR DEFAULT 'PENDING'
               CHECK(status IN ('pending','complete','refund')),
payments_amount NUMERIC(10,2) NOT NULL ,
payments_method VARCHAR(10) NOT NULL DEFAULT 'UPI'
                CHECK(payments_method IN ('UPI','CASH','CREDIT_CARD')),
orders_id INT REFERENCES eorders(orders_id)                               
);

-- create table number 6
INSERT INTO epayments
(payments_amount , payments_method, status)
VALUES
('500','CASH','complete'),
('700','UPI','refund'),
('800','CASH','pending'),
('1500','UPI','pending');

SELECT * FROM epayments;
CREATE TABLE delivery (
  delivery_id         SERIAL PRIMARY KEY ,
  delivery_addresh    TEXT NOT NULL UNIQUE DEFAULT 'saguar',
  delivery_time       TIME DEFAULT CURRENT_TIME,
  delivery_status     VARCHAR NOT NULL DEFAULT 'complete',
  orders_id           INT  REFERENCES eorders(orders_id)
);
-- COLUMN PRATICE



--LAST TABLE IN  PROJECT

INSERT INTO delivery
(delivery_addresh,delivery_status,orders_id)
VALUES
('SAGAUR','pending','1'),
('jabalpur','complete','2'),
('lalitpur','process','3'),
('mathura','complete','2');
SELECT * FROM epayments;
 ALTER TABLE payments
 ADD COLUMN email VARCHAR(20);


 select * from products;
 select category_id ,COUNT(*) as totalproduct FROM products
 GROUP BY category_id;
select * from mcustomers;
UPDATE eorders
SET customer_id = '3'
WHERE ORDERS_ID = '4';
SELECT customer_id   FROM eorders ORDER BY             
SELECT *
FROM eorders
ORDER BY customer_id ASC;
SELECT 
o.order_id,
o.customer_id,
o.order_name,
c.customer_name
FROM customers AS c 
INNER JOIN
SELECT SUM(customer_id) FROM mcustomers;
SELECT category_id , is_active, COUNT(*)AS NUMBERS FROM products
GROUP BY category_id,is_active;
SELECT P.category_id ,c.category_name,COUNT(*)
FROM products as p  
LEFT JOIN categories as c ON c.category_id = p.category_id
GROUP BY P.category_id,c.category_name;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM
customers AS c LEFT JOIN
orders AS o ON o.customer_id = c.customer_id
WHERE o.status = 'pending';

SELECT * FROM customers
WHERE customer_id IN( 
    SELECT customer_id FROM orders WHERE status ='pending');
 
SELECT * FROM eorders;
SELECT AVG(per_items_price) FROM items
SELECT * FROM items
WHERE per_items_price > (SELECT AVG(per_items_price) 
FROM items); 

HAVING AVG(per_items_price)< per_items_price;
SELECT * FROM mcustomers
SELECT * FROM mcustomers
WHERE customer_id IN (
    SELECT customer_id FROM eorders WHERE order_name IN ('momos','masala_dosa') 
);
SELECT * FROM eorders_item;
SELECT * FROM eorders;
SELECT * FROM categories;
UPDATE menu
SET  category_id = '1'
WHERE menu_id IN (6);
SELECT * FROM menu;
ALTER TABLE menu
ADD COLUMN category_id INT REFERENCES categories(category_id);
-- problem solving
WITH  category_name as (
SELECT SUM( oi.unit_price * oi.stock  ) as total_sum, m.category_id 
FROM  menu AS m LEFT JOIN 
eorders_item AS oi
ON oi.menu_id = m.menu_id 
GROUP BY m.category_id  
)
SELECT 
 cs.category_name,
 category_name.category_id,
 category_name.total_sum
 FROM category_name LEFT JOIN categories AS cs 
ON cs.category_id = category_name.category_id

WITH  category_name as (
SELECT SUM( oi.unit_price * oi.stock  ) as total_sum,
 m.category_id 
FROM  menu AS m LEFT JOIN 
eorders_item AS oi
ON oi.menu_id = m.menu_id 
GROUP BY m.category_id  
),
hsc as(
  SELECT * FROM category_name 
  ORDER BY  category_name ASC 
)
SELECT * FROM hsc;

select 
eo.customer_id,
ei.unit_price,
ei.stock,
ei.unit_price*ei.stock as total_sell
 from eorders as eo
LEFT JOIN eorders_item as ei ON
ei.orders_id = eo.orders_id
;

SELECT * FROM eorders


