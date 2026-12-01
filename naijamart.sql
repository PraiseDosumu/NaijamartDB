CREATE DATABASE naijamart_db;
USE naijamart_db;


CREATE TABLE products (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_products_name (name)
);


INSERT INTO products (name, description, category, price, quantity)
VALUES
    ('Mama Gold Rice', 'Premium long-grain parboiled rice, 50 kg bag', 'Grains', 58500.00, 25),
    ('Indomie Chicken Noodles', 'Carton of 40 packs of chicken-flavoured instant noodles', 'Noodles', 11850.00, 60),
    ('Peak Full Cream Milk', 'Twelve 400 g tins of full cream powdered milk', 'Beverages', 15500.00, 18),
    ('Maltina Bottled Drink', 'Pack of 12 malt drinks', 'Beverages', 7200.00, 40),
    ('Power Oil', 'Premium vegetable cooking oil, 5 litre bottle', 'Cooking Oil', 9250.00, 32),
    ('Dangote Sugar', 'Granulated sugar, 1 kg pack', 'Groceries', 2450.00, 75),
    ('Hollandia Yoghurt', 'Pack of 12 one-litre yoghurt drinks', 'Dairy', 14800.00, 15),
    ('Pringles Original', 'Single can of original-flavour potato chips', 'Snacks', 5500.00, 22),
    ('Tecno Spark 20', 'Entry-level Android smartphone with 128 GB storage', 'Electronics', 185000.00, 8),
    ('Klin Detergent', 'Multi-purpose laundry detergent, 4 kg pack', 'Household Items', 4700.00, 45),
    ('Golden Penny Semovita', 'Premium semolina flour, 1 kg pack', 'Groceries', 1200.00, 80),
    ('Nivea Roll-On', 'Antiperspirant roll-on deodorant, 50 ml', 'Personal Care', 3500.00, 35);

SELECT * FROM products;

SELECT name, price, quantity FROM products;

SELECT * FROM products WHERE category = 'Beverages';

SELECT * FROM products WHERE price > 5000;

SELECT * FROM products WHERE quantity < 10;

SELECT * FROM products ORDER BY name ASC;

SELECT * FROM products ORDER BY price DESC;

SELECT * FROM products ORDER BY price ASC LIMIT 5;

SELECT * FROM products ORDER BY quantity DESC LIMIT 3;


UPDATE products SET price = 61000.00 WHERE name = 'Mama Gold Rice';
SELECT price FROM products WHERE name = 'Mama Gold Rice';

UPDATE products SET quantity = 12 WHERE name = 'Tecno Spark 20';
SELECT quantity FROM products WHERE name = 'Tecno Spark 20';

UPDATE products SET category = 'Food Staples' WHERE name = 'Golden Penny Semovita';
SELECT category FROM products WHERE name = 'Golden Penny Semovita';

DELETE FROM products WHERE id = 12;

SELECT * FROM products;
