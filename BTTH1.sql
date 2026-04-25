CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE customers (
    id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(5),
    order_date DATE NOT NULL,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers 
VALUES 	('1', 'Trần Tuấn Anh', '0912345678', 'Hà Nội', 'VIP'),
		('2', 'Trần Ngọc Sơn', '0923456789', 'Ninh Bình', 'Normal'),
		('3', 'Chu Đoàn Nguyên', '0934567890', 'Hà Nội', 'Normal'),
		('4', 'Nguyễn Cao Nguyên', '0945678901', 'Hà Tĩnh', 'Normal'),
		('5', 'Bùi Hữu Nhân', '0956789012', 'Nghệ An', 'Normal'),
		('6', 'Nguyễn Lê Quốc Khánh', '0967890123', 'Hưng Yên', 'Normal'),
		('7', 'Nguyễn Hoàng Khang', '0978901234', 'Hà Nội', 'VIP');

INSERT INTO products (product_name, category, price, stock) 
VALUES 	('Sữa tươi', 'Thực phẩm', 15000, 100),
		('Bánh mì', 'Thực phẩm', 10000, 50),
		('Trứng gà', 'Thực phẩm', 30000, 0),
		('Dầu gội', 'Đồ dùng thiết yếu', 80000, 20),
		('Sữa tắm', 'Đồ dùng thiết yếu', 95000, 15),
		('Kem đánh răng', 'Đồ dùng thiết yếu', 35000, 40),
		('Vở kẻ ngang', 'Văn phòng phẩm', 12000, 200),
		('Bút bi', 'Văn phòng phẩm', 5000, 500),
		('Thước kẻ', 'Văn phòng phẩm', 7000, 100),
		('Tẩy chì', 'Văn phòng phẩm', 4000, 80);

INSERT INTO orders (customer_id, order_date, status) 
VALUES 	('1', '2025-04-20', 'completed'),
		('2', '2025-04-21', 'completed'),
		('3', '2025-04-22', 'cancelled'),
		('4', '2025-04-23', 'completed'),
		('5', '2025-04-24', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES	(1, 1, 2, 30000), 
		(1, 2, 1, 10000), 
		(1, 4, 1, 80000),
		(2, 5, 1, 95000), 
        (2, 6, 2, 70000),
		(3, 7, 5, 60000), 
        (3, 8, 10, 50000),
		(4, 9, 1, 7000), 
        (4, 10, 2, 8000),
		(5, 1, 1, 15000), 
        (5, 2, 2, 20000), 
        (5, 5, 1, 95000);