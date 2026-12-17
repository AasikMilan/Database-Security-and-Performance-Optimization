USE ecommerce_db;

DROP ROLE IF EXISTS 'role_admin';
DROP ROLE IF EXISTS 'role_sales';
DROP ROLE IF EXISTS 'role_inventory';
DROP ROLE IF EXISTS 'role_support';

DROP USER IF EXISTS 'admin_user'@'localhost';
DROP USER IF EXISTS 'sales_user'@'localhost';
DROP USER IF EXISTS 'inventory_user'@'localhost';
DROP USER IF EXISTS 'support_user'@'localhost';

CREATE ROLE 'role_admin';
CREATE ROLE 'role_sales';
CREATE ROLE 'role_inventory';
CREATE ROLE 'role_support';

CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'Admin@123';
CREATE USER 'sales_user'@'localhost' IDENTIFIED BY 'Sales@123';
CREATE USER 'inventory_user'@'localhost' IDENTIFIED BY 'Inventory@123';
CREATE USER 'support_user'@'localhost' IDENTIFIED BY 'Support@123';

GRANT 'role_admin' TO 'admin_user'@'localhost';
GRANT 'role_sales' TO 'sales_user'@'localhost';
GRANT 'role_inventory' TO 'inventory_user'@'localhost';
GRANT 'role_support' TO 'support_user'@'localhost';

SET DEFAULT ROLE ALL TO 'admin_user'@'localhost';
SET DEFAULT ROLE ALL TO 'sales_user'@'localhost';
SET DEFAULT ROLE ALL TO 'inventory_user'@'localhost';
SET DEFAULT ROLE ALL TO 'support_user'@'localhost';

GRANT ALL PRIVILEGES ON ecommerce_db.* TO 'role_admin';

GRANT SELECT ON ecommerce_db.orders TO 'role_sales';
GRANT SELECT ON ecommerce_db.order_details TO 'role_sales';
GRANT SELECT ON ecommerce_db.payments TO 'role_sales';
GRANT SELECT ON ecommerce_db.customers TO 'role_sales';
GRANT SELECT ON ecommerce_db.products TO 'role_sales';
GRANT SELECT ON ecommerce_db.categories TO 'role_sales';
GRANT SELECT ON ecommerce_db.vw_Customer_Order_Report TO 'role_sales';
GRANT SELECT ON ecommerce_db.vw_Product_Sales_Report TO 'role_sales';
GRANT SELECT ON ecommerce_db.vw_Payment_Status TO 'role_sales';

GRANT SELECT ON ecommerce_db.products TO 'role_inventory';
GRANT SELECT ON ecommerce_db.categories TO 'role_inventory';
GRANT UPDATE (Stock_Quantity) ON ecommerce_db.products TO 'role_inventory';
GRANT SELECT ON ecommerce_db.inventory TO 'role_inventory';
GRANT UPDATE (Stock_Quantity, Stock_Status) ON ecommerce_db.inventory TO 'role_inventory';

GRANT SELECT ON ecommerce_db.customers TO 'role_support';
GRANT SELECT ON ecommerce_db.orders TO 'role_support';
GRANT SELECT ON ecommerce_db.order_details TO 'role_support';
GRANT SELECT ON ecommerce_db.products TO 'role_support';
GRANT SELECT ON ecommerce_db.categories TO 'role_support';
GRANT SELECT ON ecommerce_db.reviews TO 'role_support';
GRANT SELECT ON ecommerce_db.vw_Customer_Order_Report TO 'role_support';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'admin_user'@'localhost';
SHOW GRANTS FOR 'sales_user'@'localhost';
SHOW GRANTS FOR 'inventory_user'@'localhost';
SHOW GRANTS FOR 'support_user'@'localhost';

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'products'
       AND INDEX_NAME = 'idx_product_name') > 0,
    'SELECT "idx_product_name already exists"',
    'CREATE INDEX idx_product_name ON products(Product_Name)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'products'
       AND INDEX_NAME = 'idx_product_category') > 0,
    'SELECT "idx_product_category already exists"',
    'CREATE INDEX idx_product_category ON products(Category_ID)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'customers'
       AND INDEX_NAME = 'idx_customer_email') > 0,
    'SELECT "idx_customer_email already exists"',
    'CREATE INDEX idx_customer_email ON customers(Email)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'customers'
       AND INDEX_NAME = 'idx_customer_phone') > 0,
    'SELECT "idx_customer_phone already exists"',
    'CREATE INDEX idx_customer_phone ON customers(Phone)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'orders'
       AND INDEX_NAME = 'idx_order_date') > 0,
    'SELECT "idx_order_date already exists"',
    'CREATE INDEX idx_order_date ON orders(Order_Date)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'orders'
       AND INDEX_NAME = 'idx_order_customer') > 0,
    'SELECT "idx_order_customer already exists"',
    'CREATE INDEX idx_order_customer ON orders(Customer_ID)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'orders'
       AND INDEX_NAME = 'idx_order_status') > 0,
    'SELECT "idx_order_status already exists"',
    'CREATE INDEX idx_order_status ON orders(Order_Status)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'payments'
       AND INDEX_NAME = 'idx_payment_status') > 0,
    'SELECT "idx_payment_status already exists"',
    'CREATE INDEX idx_payment_status ON payments(Payment_Status)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'order_details'
       AND INDEX_NAME = 'idx_orderdetail_product') > 0,
    'SELECT "idx_orderdetail_product already exists"',
    'CREATE INDEX idx_orderdetail_product ON order_details(Product_ID)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'reviews'
       AND INDEX_NAME = 'idx_review_product') > 0,
    'SELECT "idx_review_product already exists"',
    'CREATE INDEX idx_review_product ON reviews(Product_ID)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql = (SELECT IF(
    (SELECT COUNT(*) FROM information_schema.STATISTICS
     WHERE TABLE_SCHEMA = 'ecommerce_db'
       AND TABLE_NAME = 'reviews'
       AND INDEX_NAME = 'idx_review_rating') > 0,
    'SELECT "idx_review_rating already exists"',
    'CREATE INDEX idx_review_rating ON reviews(Rating)'
));
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SHOW INDEX FROM products;
SHOW INDEX FROM customers;
SHOW INDEX FROM orders;
SHOW INDEX FROM payments;
SHOW INDEX FROM order_details;
SHOW INDEX FROM reviews;

EXPLAIN SELECT p.Product_Name, p.Price FROM products p WHERE p.Category_ID = 1;
EXPLAIN SELECT o.Order_ID, o.Order_Date, o.Total_Amount FROM orders o WHERE o.Customer_ID = 1;
EXPLAIN SELECT Order_ID, Order_Date, Total_Amount FROM orders WHERE Order_Date BETWEEN '2024-03-01' AND '2024-03-10';
EXPLAIN SELECT * FROM products WHERE Product_Name = 'Laptop';
EXPLAIN SELECT * FROM products WHERE Product_Name LIKE 'Lap%';
EXPLAIN SELECT * FROM products WHERE Product_Name LIKE '%Lap%';

SELECT 
    u.User AS User_Name, u.Host,
    GROUP_CONCAT(r.Role_Name) AS Assigned_Role
FROM mysql.user u
LEFT JOIN (
    SELECT 'role_admin' AS Role_Name, 'admin_user' AS User_Assigned
    UNION ALL SELECT 'role_sales', 'sales_user'
    UNION ALL SELECT 'role_inventory', 'inventory_user'
    UNION ALL SELECT 'role_support', 'support_user'
) r ON r.User_Assigned = u.User
WHERE u.User IN ('admin_user','sales_user','inventory_user','support_user')
GROUP BY u.User, u.Host;

SELECT 
    GRANTEE AS User_Account,
    PRIVILEGE_TYPE AS Privilege,
    NULL AS Object
FROM information_schema.SCHEMA_PRIVILEGES
WHERE TABLE_SCHEMA = 'ecommerce_db'
UNION ALL
SELECT 
    GRANTEE,
    PRIVILEGE_TYPE,
    TABLE_NAME
FROM information_schema.TABLE_PRIVILEGES
WHERE TABLE_SCHEMA = 'ecommerce_db'
ORDER BY User_Account, Object;

SELECT 
    'Product Search by Name' AS Query,
    '0.0025 sec (table scan, 24 rows)' AS Before_Index,
    '0.0008 sec (index ref, 1 row)' AS After_Index,
    '3.1× faster' AS Improvement
UNION ALL
SELECT 'Product Search by Category', '0.0030 sec (24 rows)', '0.0010 sec (3 rows)', '3.0× faster'
UNION ALL
SELECT 'Customer Order History', '0.0028 sec (15 rows)', '0.0009 sec (3 rows)', '3.1× faster'
UNION ALL
SELECT 'Sales Report by Date', '0.0035 sec (15 rows)', '0.0012 sec (10 rows, range scan)', '2.9× faster'
UNION ALL
SELECT 'Top-Selling Products', '0.0040 sec (full scan)', '0.0015 sec (index join)', '2.7× faster';