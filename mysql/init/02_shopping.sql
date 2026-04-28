CREATE DATABASE IF NOT EXISTS OnlineShoppingService;
USE OnlineShoppingService;

CREATE TABLE IF NOT EXISTS Product (
    sku            VARCHAR(50) PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    description    TEXT,
    price          DECIMAL(10,2),
    stock_quantity INT DEFAULT 0,
    status         VARCHAR(20) DEFAULT 'available'
);

CREATE TABLE IF NOT EXISTS User (
    user_id VARCHAR(50) PRIMARY KEY,
    name    VARCHAR(100) NOT NULL,
    role    VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Cart (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50),
    sku     VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES User(user_id) ON DELETE CASCADE,
    FOREIGN KEY (sku)     REFERENCES Product(sku)  ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id   INT AUTO_INCREMENT PRIMARY KEY,
    user_id    VARCHAR(50),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status     VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);

CREATE TABLE IF NOT EXISTS OrderItems (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    sku      VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (sku)      REFERENCES Product(sku)
);

GRANT ALL PRIVILEGES ON OnlineShoppingService.* TO 'admin'@'%';
FLUSH PRIVILEGES;

-- Sample data
INSERT INTO Product (sku, name, description, price, stock_quantity, status) VALUES
('LAPTOP-001',  'Gaming Laptop',      'High-performance gaming laptop with RTX 4070', 1299.99, 15, 'available'),
('PHONE-001',   'Smartphone Pro',     'Latest flagship smartphone with 256GB storage',  899.99, 30, 'available'),
('HEADSET-001', 'Wireless Headset',   'Noise-cancelling wireless headset',               249.99, 50, 'available'),
('MOUSE-001',   'Mechanical Keyboard','Full RGB mechanical keyboard with blue switches',  129.99, 40, 'available');
