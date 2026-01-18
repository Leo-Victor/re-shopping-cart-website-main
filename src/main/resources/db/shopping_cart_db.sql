-- 1. TẠO VÀ SỬ DỤNG ĐÚNG DATABASE (Khớp với cấu hình trong Spring Boot)
CREATE DATABASE IF NOT EXISTS shopping_cart_db;
USE shopping_cart_db;

-- =====================
-- 2. XÓA DỮ LIỆU CŨ ĐỂ TRÁNH LỖI TRÙNG (Reset lại từ đầu)
-- =====================
SET FOREIGN_KEY_CHECKS = 0; -- Tắt kiểm tra khóa ngoại tạm thời để xóa được
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS carts;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1; -- Bật lại

-- =====================
-- 3. TẠO BẢNG USERS
-- =====================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- =====================
-- 4. TẠO BẢNG PRODUCTS
-- =====================
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    image_url VARCHAR(255),
    price DECIMAL(10,2) NOT NULL
);

-- =====================
-- 5. TẠO BẢNG CARTS
-- =====================
CREATE TABLE carts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- =====================
-- 6. TẠO BẢNG CART ITEMS
-- =====================
CREATE TABLE cart_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (cart_id) REFERENCES carts(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

ALTER TABLE cart_items
ADD CONSTRAINT uk_cart_product UNIQUE (cart_id, product_id);

-- =====================
-- 7. THÊM DỮ LIỆU MẪU (Đã sửa lại tên ảnh cho đúng)
-- =====================

-- Thêm User
INSERT INTO users (name) VALUES ('Nguyen Van A');

-- Thêm Sản phẩm (Lưu ý: Tên ảnh phải khớp chính xác với file trong thư mục static/css/img)
INSERT INTO products (name, image_url, price) VALUES
('Ốp điện thoại', 'op-dien-thoai.jpg', 155000),
('Sạc dự phòng', 'sac-du-phong.JPG', 250000),    -- Đã sửa tên ảnh và tên sản phẩm cho khớp
('Cổng chuyển USB', 'cong-chuyen-usb.jpg', 120000),
('Bình giữ nhiệt', 'binh-giu-nhiet.jpg', 85000);

-- Thêm Giỏ hàng cho User 1
INSERT INTO carts (user_id) VALUES (1);

-- Thêm sẵn 1 món vào giỏ để test
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (1, 1, 1);





-- 1. CHỌN KHO HÀNG (Dòng này sửa lỗi 1046)
USE shopping_cart_db;

-- 2. DỌN DẸP DỮ LIỆU CŨ (Để nạp mới tinh)
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS carts;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

-- 3. TẠO KỆ HÀNG (Tạo bảng)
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

-- 4. XẾP HÀNG LÊN KỆ (Thêm dữ liệu)
INSERT INTO users (name) VALUES ('Leo');

INSERT INTO products (name, image_url, price) VALUES
('Ốp điện thoại', 'op-dien-thoai.jpg', 155000),
('Sạc dự phòng', 'sac-du-phong.JPG', 250000),
('Cổng chuyển USB', 'cong-chuyen-usb.jpg', 120000),
('Bình giữ nhiệt', 'binh-giu-nhiet.jpg', 85000);

INSERT INTO carts (user_id) VALUES (1);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (1, 1, 1);