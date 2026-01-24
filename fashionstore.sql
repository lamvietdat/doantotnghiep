CREATE DATABASE IF NOT EXISTS fashionstore;
USE fashionstore;

-- 1. Danh mục sản phẩm
CREATE TABLE category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    category_name NVARCHAR(255)
);

-- 2. Bảng người dùng
CREATE TABLE user (
    id VARCHAR(255) PRIMARY KEY,
    user_name NVARCHAR(255),
    email VARCHAR(255),
    password VARCHAR(255),
    phone VARCHAR(20),
    role VARCHAR(50), -- admin hoặc user
    avatar VARCHAR(255),
    is_active INT DEFAULT 1
);

-- 3. Bảng sản phẩm
CREATE TABLE product (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name NVARCHAR(255),
    price INT,
    description TEXT,
    quantity BIGINT, -- Tổng số lượng
    category_id INT,
    is_active INT DEFAULT 1,
    created_at DATE,
    FOREIGN KEY (category_id) REFERENCES category(id)
);

-- 4. Hình ảnh sản phẩm
CREATE TABLE product_image (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    url_image VARCHAR(500),
    FOREIGN KEY (product_id) REFERENCES product(id)
);

-- 5. Bảng kích thước (Size)
CREATE TABLE size (
    id INT PRIMARY KEY AUTO_INCREMENT,
    size_name VARCHAR(50)
);

-- 6. Quản lý kho theo Size
CREATE TABLE product_size (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    size_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (size_id) REFERENCES size(id)
);

-- 7. Đơn hàng
CREATE TABLE `order` (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(255),
    fullname NVARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20),
    address NVARCHAR(500),
    total INT,
    payment_method NVARCHAR(100),
    status NVARCHAR(100),
    booking_date DATE,
    FOREIGN KEY (user_id) REFERENCES user(id)
);

-- 8. Chi tiết đơn hàng
CREATE TABLE order_item (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    size_id INT,
    count INT,
    FOREIGN KEY (order_id) REFERENCES `order`(id),
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (size_id) REFERENCES size(id)
);

-- 9. Giỏ hàng
CREATE TABLE cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(255),
    product_id INT,
    size_id INT,
    count INT,
    FOREIGN KEY (user_id) REFERENCES user(id),
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (size_id) REFERENCES size(id)
);


