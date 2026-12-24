CREATE TABLE categories (
    category_id  SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE,
    description TEXT
);

CREATE TABLE products (
    product_id  SERIAL PRIMARY KEY,
    categort_id INT NOT NULL REFERENCES categories(category_id),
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
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING'
                        CHECK (status IN ('pening','processing', 'compelted','cancelled','refund)'),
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


SELECT * FROM products;

  SELECT * FROM categories;
  SELECT 
  category_name AS MY_DEEPA
  FROM categories;
SELECT * FROM customers;
SELECT DISTINCT country,city FROM customers;
SELECT * FROM p
  UPDATE products
  SET price 
  WHERE 
UPDATE product_id  
S
