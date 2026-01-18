-- DÒNG QUAN TRỌNG NHẤT: BƯỚC VÀO KHO
USE shopping_cart_db;

-- =============================================
-- DỌN DẸP DỮ LIỆU CŨ (Để tránh lỗi trùng lặp)
-- =============================================
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS carts;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

-- =============================================
-- TẠO LẠI BẢNG (KỆ HÀNG)
-- =============================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    image_url VARCHAR(255),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE carts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE cart_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (cart_id) REFERENCES carts(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- =============================================
-- NẠP DỮ LIỆU (HÀNG HÓA)
-- =============================================
INSERT INTO users (name) VALUES ('Leo');

INSERT INTO products (name, image_url, price) VALUES
('Ốp điện thoại', 'op-dien-thoai.jpg', 155000),
('Sạc dự phòng', 'sac-du-phong.JPG', 250000),
('Cổng chuyển USB', 'cong-chuyen-usb.jpg', 120000),
('Bình giữ nhiệt', 'binh-giu-nhiet.jpg', 85000);

INSERT INTO carts (user_id) VALUES (1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (1, 1, 1);