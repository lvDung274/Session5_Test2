CREATE TABLE IF products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    total_price INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO products (product_id, product_name, category) VALUES
(1, 'Laptop Dell', 'Electronics'),
(2, 'IPhone 15', 'Electronics'),
(3, 'Bàn học gỗ', 'Furniture'),
(4, 'Ghế xoay', 'Furniture');
INSERT INTO orders (order_id, product_id, quantity, total_price) VALUES
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

SELECT 
    p.product_name, 
    temp.total_revenue
FROM products p
INNER JOIN (
    SELECT product_id, SUM(total_price) AS total_revenue
    FROM orders
    GROUP BY product_id
) temp ON p.product_id = temp.product_id
WHERE temp.total_revenue = (SELECT MAX(sub_revenue)
    FROM (
        SELECT SUM(total_price) AS sub_revenue
        FROM orders
        GROUP BY product_id
    ) max_finder
);
SELECT 
    p.category,
    SUM(o.total_price) AS total_revenue
FROM products p
INNER JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;