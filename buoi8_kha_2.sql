CREATE DATABASE buoi8_kha_2;
CREATE TABLE inventory
(
    product_id   SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity     INT
);

INSERT INTO inventory(product_name, quantity)
VALUES ('Laptop Dell Inspiron', 15),
       ('Chuột Logitech M331', 50),
       ('Bàn phím cơ Akko', 30),
       ('Iphone 15 Pro Max', 20),
       ('Tai nghe Sony WH-1000XM5', 12),
       ('Màn hình LG 27 inch', 25),
       ('Macbook Air M3', 10),
       ('Ổ cứng SSD 1TB', 40),
       ('Webcam Logitech C920', 18),
       ('Sạc nhanh 65W', 60),
       ('Dây cáp Type-C', 100),
       ('Loa Bluetooth JBL', 35),
       ('Máy tính bảng Samsung Tab', 22),
       ('USB 64GB', 80),
       ('Ghế công thái học', 8);

SELECT *
FROM inventory;

-- Viết một Procedure có tên check_stock(p_id INT, p_qty INT) để:
-- Kiểm tra xem sản phẩm có đủ hàng không
-- Nếu quantity < p_qty, in ra thông báo lỗi bằng RAISE EXCEPTION ‘Không đủ hàng trong kho’
-- Gọi Procedure với các trường hợp:
-- Một sản phẩm có đủ hàng
-- Một sản phẩm không đủ hàng


CREATE OR REPLACE PROCEDURE check_stock(
    p_id INT,
    p_qty INT)
language plpgsql
AS $$
    DECLARE
    v_quantity INT;
    BEGIN
        SELECT i.quantity INTO v_quantity FROM inventory i ;

        IF v_quantity<p_qty THEN
            RAISE EXCEPTION 'Không đủ hàng trong kho';
        ELSE
            RAISE NOTICE
                'Sản phẩm đủ hàng. Tồn kho hiện tại: %, yêu cầu mua: %',
                v_quantity,
                p_qty;
        end if;
    END;
    $$;
-- Một sản phẩm có đủ hàng
CALL check_stock(1,10);
-- Một sản phẩm không đủ hàng
CALL check_stock(2,20);
