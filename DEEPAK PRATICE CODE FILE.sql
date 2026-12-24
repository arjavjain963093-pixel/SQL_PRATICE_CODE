CREATE DATABASE ecommerce_db;

CREATE TABLE branch ( 
    branch_id     SERIAL PRIMARY KEY,
    branch_name   VARCHAR(50) NOT NULL,
    location      VARCHAR(40) DEFAULT 'SAGAUR',
    branch_head   VARCHAR(40) NOT NULL,
    created_at    TIMESTAMP DEFAULT NOW()
);

INSERT INTO branch
(branch_name,location,branch_head)
VALUES
('BOB','MATHURA','AAGAM JAIN'),
('SGB','MATHURA','JENENDRA JAIN'),
('MEESHO','Mumbai','deepak jain'),
('amazon','USA','WILL JACKS ');

 

-- second table are create in employess table

CREATE TABLE worker
(
   worker_id      SERIAL PRIMARY KEY,
   first_name     VARCHAR(30) NOT NULL,
   last_name      VARCHAR(40),
   email          VARCHAR(50) NOT NULL UNIQUE,
   salary         NUMERIC(10,2)
                  CHECK(salary > 0),
   branch_id      INT REFERENCES branch(branch_id) NOT NULL,
   hire_date      TIMESTAMP DEFAULT NOW()               
);


INSERT INTO worker
(first_name,last_name,email,salary,phone)
VALUES
('DEEPAK','JAIN','deepak.9435@gmail.com','50000','532456343'),
('MAYANK','jain','mayank.4663@gmail.com','45325','654656754'),
('PRATHAM','JAIN','PRATHAM.5454@gmail.com','40000','534634624'),
('aagam','jain','aagam.5436@gmail.com','35000','5734259997');


--  second table are completly after than third table are crated

CREATE TABLE shopper
(shopper_id    SERIAL PRIMARY KEY ,
 first_name    VARCHAR(30)  NOT NULL,
 last_name     VARCHAR(50)  DEFAULT 'JAIN'
                CHECK(last_name IN( 'chamar','JAIN','thakur')),
 phone_no       VARCHAR(15) NOT NULL,
 email          VARCHAR(50) DEFAULT 'DEEPAKJAIN.765325@GMAIL.COM',
 country_name   VARCHAR(40) DEFAULT 'INDIA',
 city_name      VARCHAR(54) NOT NULL,
 creatd_at      TIMESTAMP  DEFAULT NOW()      
 );
INSERT INTO shopper
(first_name,last_name,phone_no,email,city_name)
VALUES
('deepak','chamar','64625433','deepak.423@gmailcom','sagar'),
('mayank','JAIN','654654637','mayankjain423@gmail.com','bhopal'),
('pratham','thakur','54365436','pratham55423@gmail.com','lalitpur'),
('raj','JAIN','53466433','RAJ34523@GMAIL.COM','RANITHAL'); 

SELECT * FROM shopper;

--  fourth table are created

CREATE TABLE classes
(  
  classes_id      SERIAL PRIMARY KEY,
  classes_name    VARCHAR(50) NOT NULL UNIQUE,
  description      TEXT  DEFAULT 'UNIQUEPRODUCT',
  created_at       TIMESTAMP  DEFAULT NOW()
 );

INSERT INTO classes 
( classes_name)
VALUES
('eletronic'),
('wood_product'),
('cloths'),
('mobile');

SELECT * FROM classes

--  FIFTH TABLE IN CREATE BY ITEMS
CREATE TABLE items
( 
  items_id     SERIAL PRIMARY KEY,
  items_name   VARCHAR(20) NOT NULL,
  stock_items  INT CHECK (stock_items > 0),
per_items_price NUMERIC(10,2) NOT NULL
                CHECK(per_items_price>500),
  is_active     BOOLEAN DEFAULT TRUE,
  created_at    TIMESTAMP DEFAULT NOW()              
 );

 INSERT INTO items
 (items_name,stock_items,per_items_price )
 VALUES
 ('WIRELESS MOUSE','10','510'),
 ('WIRELESS KEYBOARD','15','1000'),
 ('SHIRT','50','900'),
 ('I_PHONE','20','20000');
 






