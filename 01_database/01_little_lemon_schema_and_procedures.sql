-- Little Lemon database project | MySQL 8.0+
CREATE DATABASE IF NOT EXISTS little_lemon;
USE little_lemon;
SET FOREIGN_KEY_CHECKS=0;
DROP VIEW IF EXISTS vw_menu_sales;
DROP TABLE IF EXISTS order_items, orders, menu_items, bookings, customers;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(60) NOT NULL,
 last_name VARCHAR(60) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 phone VARCHAR(30),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE bookings (
 booking_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_id INT NOT NULL,
 booking_date DATE NOT NULL,
 booking_time TIME NOT NULL,
 table_no SMALLINT UNSIGNED NOT NULL,
 guests TINYINT UNSIGNED NOT NULL,
 booking_status ENUM('Confirmed','Cancelled','Completed') NOT NULL DEFAULT 'Confirmed',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_booking_customer FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
 CONSTRAINT chk_guests CHECK(guests BETWEEN 1 AND 20),
 INDEX idx_booking_datetime(booking_date, booking_time)
) ENGINE=InnoDB;

CREATE TABLE menu_items (
 menu_item_id INT AUTO_INCREMENT PRIMARY KEY,
 item_name VARCHAR(120) NOT NULL UNIQUE,
 category VARCHAR(60) NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL CHECK(unit_price >= 0),
 is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 booking_id INT NULL,
 customer_id INT NOT NULL,
 order_date DATETIME NOT NULL,
 order_status ENUM('Placed','Preparing','Completed','Cancelled') NOT NULL DEFAULT 'Placed',
 payment_method ENUM('Cash','Card','Online') NOT NULL DEFAULT 'Card',
 CONSTRAINT fk_order_booking FOREIGN KEY(booking_id) REFERENCES bookings(booking_id) ON DELETE SET NULL,
 CONSTRAINT fk_order_customer FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
 INDEX idx_order_date(order_date)
) ENGINE=InnoDB;

CREATE TABLE order_items (
 order_item_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 menu_item_id INT NOT NULL,
 quantity SMALLINT UNSIGNED NOT NULL CHECK(quantity > 0),
 unit_price DECIMAL(10,2) NOT NULL,
 discount_amount DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(discount_amount >= 0),
 CONSTRAINT fk_item_order FOREIGN KEY(order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
 CONSTRAINT fk_item_menu FOREIGN KEY(menu_item_id) REFERENCES menu_items(menu_item_id)
) ENGINE=InnoDB;

INSERT INTO customers(first_name,last_name,email,phone) VALUES
('Amina','Kato','amina@example.test','0700000001'),
('Daniel','Okello','daniel@example.test','0700000002'),
('Sarah','Nabirye','sarah@example.test','0700000003'),
('James','Mugisha','james@example.test','0700000004'),
('Grace','Achieng','grace@example.test','0700000005');

INSERT INTO bookings(customer_id,booking_date,booking_time,table_no,guests,booking_status) VALUES
(1,'2026-01-10','18:00:00',3,2,'Completed'),
(2,'2026-01-10','19:00:00',5,4,'Completed'),
(3,'2026-01-11','13:00:00',2,3,'Confirmed'),
(4,'2026-01-12','20:00:00',7,2,'Confirmed'),
(5,'2026-01-13','18:30:00',1,5,'Cancelled');

INSERT INTO menu_items(item_name,category,unit_price) VALUES
('Bruschetta','Starters',8.50),('Greek Salad','Salads',11.00),
('Grilled Fish','Mains',22.00),('Lemon Dessert','Desserts',7.50),
('Pasta Primavera','Mains',16.00),('Fresh Lemonade','Drinks',4.50);

INSERT INTO orders(booking_id,customer_id,order_date,order_status,payment_method) VALUES
(1,1,'2026-01-10 18:20:00','Completed','Card'),
(2,2,'2026-01-10 19:15:00','Completed','Cash'),
(3,3,'2026-01-11 13:10:00','Completed','Online'),
(4,4,'2026-01-12 20:10:00','Preparing','Card'),
(NULL,1,'2026-01-14 12:00:00','Completed','Cash');

INSERT INTO order_items(order_id,menu_item_id,quantity,unit_price,discount_amount) VALUES
(1,1,2,8.50,0),(1,6,2,4.50,0),(2,3,2,22.00,2),
(2,2,1,11.00,0),(3,5,2,16.00,0),(3,4,2,7.50,0),
(4,3,1,22.00,0),(4,6,3,4.50,0),(5,1,1,8.50,0);

CREATE OR REPLACE VIEW vw_menu_sales AS
SELECT o.order_id,o.order_date,DATE(o.order_date) sales_date,YEAR(o.order_date) sales_year,
 c.customer_id,CONCAT(c.first_name,' ',c.last_name) customer_name,
 mi.menu_item_id,mi.item_name,mi.category,oi.quantity,oi.unit_price,oi.discount_amount,
 (oi.quantity*oi.unit_price-oi.discount_amount) net_sales,o.payment_method,o.order_status
FROM orders o JOIN customers c ON c.customer_id=o.customer_id
JOIN order_items oi ON oi.order_id=o.order_id JOIN menu_items mi ON mi.menu_item_id=oi.menu_item_id;

DELIMITER //
DROP PROCEDURE IF EXISTS GetMaxQuantity//
CREATE PROCEDURE GetMaxQuantity()
BEGIN SELECT COALESCE(MAX(quantity),0) AS max_quantity FROM order_items; END//

DROP PROCEDURE IF EXISTS ManageBooking//
CREATE PROCEDURE ManageBooking(IN p_date DATE, IN p_time TIME, IN p_table SMALLINT, IN p_guests TINYINT)
BEGIN
 DECLARE v_count INT DEFAULT 0;
 SELECT COUNT(*) INTO v_count FROM bookings
 WHERE booking_date=p_date AND booking_time=p_time AND table_no=p_table AND booking_status='Confirmed';
 IF v_count>0 THEN SELECT 'Table is already booked for that date and time.' AS message;
 ELSE
  INSERT INTO bookings(customer_id,booking_date,booking_time,table_no,guests,booking_status)
  VALUES(1,p_date,p_time,p_table,p_guests,'Confirmed');
  SELECT 'Booking created successfully.' AS message,LAST_INSERT_ID() AS booking_id;
 END IF;
END//

DROP PROCEDURE IF EXISTS UpdateBooking//
CREATE PROCEDURE UpdateBooking(IN p_id INT, IN p_date DATE, IN p_time TIME, IN p_table SMALLINT, IN p_guests TINYINT)
BEGIN
 UPDATE bookings SET booking_date=p_date,booking_time=p_time,table_no=p_table,guests=p_guests
 WHERE booking_id=p_id AND booking_status<>'Cancelled';
 SELECT ROW_COUNT() AS rows_updated;
END//

DROP PROCEDURE IF EXISTS AddBooking//
CREATE PROCEDURE AddBooking(IN p_customer INT, IN p_date DATE, IN p_time TIME, IN p_table SMALLINT, IN p_guests TINYINT)
BEGIN
 INSERT INTO bookings(customer_id,booking_date,booking_time,table_no,guests,booking_status)
 VALUES(p_customer,p_date,p_time,p_table,p_guests,'Confirmed');
 SELECT LAST_INSERT_ID() AS booking_id;
END//

DROP PROCEDURE IF EXISTS CancelBooking//
CREATE PROCEDURE CancelBooking(IN p_id INT)
BEGIN
 UPDATE bookings SET booking_status='Cancelled' WHERE booking_id=p_id AND booking_status<>'Cancelled';
 SELECT ROW_COUNT() AS rows_cancelled;
END//
DELIMITER ;

-- Verification
SHOW TABLES;
CALL GetMaxQuantity();
SELECT * FROM vw_menu_sales;
