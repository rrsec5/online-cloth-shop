DROP SCHEMA IF EXISTS `online_shop` ;

CREATE SCHEMA IF NOT EXISTS `online_shop`;

USE `online_shop` ;

DROP TABLE IF EXISTS `category` ;

CREATE TABLE IF NOT EXISTS `category` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE INDEX `category_name` (`name` ASC) VISIBLE)
ENGINE = InnoDB;

DROP TABLE IF EXISTS `brand` ;

CREATE TABLE IF NOT EXISTS `brand` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL,
    `country` VARCHAR(50) NULL,
    PRIMARY KEY (id),
    UNIQUE INDEX `brand_name` (`name` ASC) VISIBLE);

DROP TABLE IF EXISTS `product_color` ;

CREATE TABLE IF NOT EXISTS `product_color` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(30) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE INDEX `color_name` (`name` ASC) VISIBLE);

DROP TABLE IF EXISTS `size` ;

CREATE TABLE IF NOT EXISTS `size` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(10) NOT NULL,  -- S, M, L, XL, 42, 43 etc.
    PRIMARY KEY (id),
    UNIQUE INDEX `size_name` (`name` ASC) VISIBLE);

DROP TABLE IF EXISTS `product` ;

CREATE TABLE IF NOT EXISTS `product` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `category_id` INT UNSIGNED NOT NULL,
  `brand_id` INT UNSIGNED NOT NULL,
  `color_id` INT UNSIGNED NOT NULL,
  `size_id` INT UNSIGNED NOT NULL,
  `price` FLOAT(6) NOT NULL DEFAULT '0.00',
  `amount` INT UNSIGNED NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_product_category`
        FOREIGN KEY (`category_id`)
        REFERENCES `category`(`id`)
        ON DELETE RESTRICT,
    CONSTRAINT `fk_product_brand`
        FOREIGN KEY (`brand_id`)
        REFERENCES `brand`(`id`)
        ON DELETE RESTRICT,
    CONSTRAINT `fk_product_color`
        FOREIGN KEY (`color_id`)
        REFERENCES `product_color`(`id`)
        ON DELETE RESTRICT,
    CONSTRAINT `fk_product_size`
        FOREIGN KEY (`size_id`)
        REFERENCES `size`(`id`)
        ON DELETE RESTRICT);


DROP TABLE IF EXISTS `gender` ;

CREATE TABLE IF NOT EXISTS `gender` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `gender` VARCHAR(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `gender_u` (`gender` ASC) VISIBLE);


DROP TABLE IF EXISTS `delivery` ;

CREATE TABLE IF NOT EXISTS `delivery` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `address` TEXT NOT NULL,
  `price` FLOAT(6) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`));


DROP TABLE IF EXISTS `role` ;

CREATE TABLE IF NOT EXISTS `role` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(20) NOT NULL,
  `description` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `role_name_u` (`name` ASC) VISIBLE);


DROP TABLE IF EXISTS `user` ;

CREATE TABLE IF NOT EXISTS `user` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `firstname` VARCHAR(20) NOT NULL,
  `lastname` VARCHAR(20) NOT NULL,
  `gender_id` INT UNSIGNED NOT NULL,
  `birthday` DATE NOT NULL,
  `phone` VARCHAR(12) NOT NULL,
  `username` VARCHAR(20) NOT NULL,
  `password` VARCHAR(20) NOT NULL,
  `role_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `phone_u` (`phone` ASC) VISIBLE,
  UNIQUE INDEX `username_u` (`username` ASC) VISIBLE,
  CONSTRAINT `fk_user_role`
    FOREIGN KEY (`role_id`)
    REFERENCES `role` (`id`),
  CONSTRAINT `fk_user_gender`
    FOREIGN KEY (`gender_id`)
    REFERENCES `gender` (`id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT);

DROP TABLE IF EXISTS `order_status` ;

CREATE TABLE IF NOT EXISTS `order_status` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(35) NOT NULL,
  `description` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE `status_name_u` (`name` ASC) VISIBLE);

DROP TABLE IF EXISTS `payment_method`;

CREATE TABLE `payment_method` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL,
    PRIMARY KEY(id),
    UNIQUE `payment_method_name` (`name` ASC) VISIBLE);

DROP TABLE IF EXISTS `payment_status`;

CREATE TABLE `payment_status` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(30) NOT NULL,
    PRIMARY KEY(id),
    UNIQUE `payment_status_name` (`name` ASC) VISIBLE);

DROP TABLE IF EXISTS `payment`;

CREATE TABLE `payment` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `payment_method_id` INT UNSIGNED NOT NULL,
    `payment_status_id` INT UNSIGNED NOT NULL,
    PRIMARY KEY(id),
    CONSTRAINT `fk_payment_method`
      FOREIGN KEY (`payment_method_id`)
      REFERENCES `payment_method`(`id`)
      ON DELETE RESTRICT,

    CONSTRAINT `fk_payment_status`
      FOREIGN KEY (`payment_status_id`)
      REFERENCES `payment_status`(`id`)
      ON DELETE RESTRICT);


DROP TABLE IF EXISTS `order` ;

CREATE TABLE IF NOT EXISTS `order` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` INT UNSIGNED NULL DEFAULT NULL,
  `create_date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_status_id` INT UNSIGNED NOT NULL,
  `delivery_id` INT UNSIGNED NULL DEFAULT NULL,
  `total` FLOAT(8) NULL DEFAULT '0.00',
  `payment_id` INT UNSIGNED NULL DEFAULT NULL,
  `user_wishes` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_order_user`
    FOREIGN KEY (`user_id`)
    REFERENCES `user` (`id`)
    ON DELETE SET NULL,
  CONSTRAINT `fk_order_status`
    FOREIGN KEY (`order_status_id`)
    REFERENCES `order_status` (`id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT,
  CONSTRAINT `fk_order_delivery`
    FOREIGN KEY (`delivery_id`)
    REFERENCES `delivery` (`id`)
    ON DELETE SET NULL,
  CONSTRAINT `fk_order_payment`
    FOREIGN KEY (`payment_id`)
    REFERENCES `payment`(`id`)
    ON DELETE SET NULL);

DROP TABLE IF EXISTS `shopping_cart` ;

CREATE TABLE IF NOT EXISTS `shopping_cart` (
  `order_id` INT UNSIGNED NOT NULL,
  `product_id` INT UNSIGNED NOT NULL,
  `price` FLOAT(6) NULL DEFAULT '0.00',
  `count` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`order_id`, `product_id`),
  CONSTRAINT `fk_shopping_cart_order`
    FOREIGN KEY (`order_id`)
    REFERENCES `order` (`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_shopping_cart_product`
    FOREIGN KEY (`product_id`)
    REFERENCES `product` (`id`));

-- -----------------------------------------------------
-- procedure add_order_product
-- -----------------------------------------------------

USE `online_shop`;
DROP FUNCTION IF EXISTS `get_product_stock`;

DELIMITER //
CREATE FUNCTION  get_product_stock(product_id INT UNSIGNED)
RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE stock INT;
  SELECT `amount` INTO stock
  FROM `product`
  WHERE `id` = product_id;
  RETURN stock;
END;	
//
DELIMITER ;

DROP PROCEDURE IF EXISTS `add_shopping_cart`;
DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `add_shopping_cart`(
    IN p_order_id INT,
    IN p_product_id INT,
    IN p_count INT
)
BEGIN
    DECLARE p_price FLOAT(6);

    -- Cheking the number of products in stock
    IF get_product_stock(p_product_id) < p_count THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Not enough stock for this order.';
    ELSE
		-- Getting the price of the product from the product table
        SELECT price INTO p_price FROM product WHERE id = p_product_id;
        
        -- Add a record to the shopping_cart table
        INSERT INTO shopping_cart (order_id, product_id, price, count)
        VALUES (p_order_id, p_product_id, p_price, p_count);

        -- Reducing the number of products in stock
        UPDATE product
        SET amount = amount - p_count
        WHERE id = p_product_id;
    END IF;
END$$
DELIMITER ;


DROP TRIGGER IF EXISTS before_order_insert_delivery;
DELIMITER //
CREATE TRIGGER before_order_insert_delivery 
BEFORE INSERT ON `order` 
FOR EACH ROW 
BEGIN 
    -- Checking whether the order includes delivery.
    IF NEW.delivery_id IS NOT NULL THEN
        SET NEW.total = IFNULL(NEW.total, 0) + 
                        (SELECT price FROM delivery WHERE id = NEW.delivery_id);
    ELSE
        SET NEW.total = IFNULL(NEW.total, 0); -- If there is no delivery, set total = 0 if it is NULL
    END IF;
END;
//
DELIMITER ;

DROP TRIGGER IF EXISTS after_delivery_update;
DELIMITER //
CREATE TRIGGER after_delivery_update
AFTER UPDATE ON delivery
FOR EACH ROW
BEGIN
  -- Update the total field for all orders that use the updated delivery
  UPDATE `order`
  SET total = total - OLD.price + NEW.price
  WHERE delivery_id = NEW.id;
END;
//
DELIMITER ;

DROP TRIGGER IF EXISTS before_delivery_delete;
DELIMITER //
CREATE TRIGGER before_delivery_delete
BEFORE DELETE ON delivery
FOR EACH ROW
BEGIN
  -- Subtract the delivery price from the total value for all orders using this delivery
  UPDATE `order`
  SET total = total - OLD.price,
      delivery_id = NULL
  WHERE delivery_id = OLD.id;
END;
//
DELIMITER ;

DROP TRIGGER IF EXISTS after_shopping_cart_insert;
DELIMITER //
CREATE TRIGGER after_shopping_cart_insert
AFTER INSERT ON shopping_cart
FOR EACH ROW
BEGIN
  -- Add to the total of the corresponding order
  UPDATE `order`
  SET total = total + (NEW.price * NEW.count)
  WHERE id = NEW.order_id;
END;
//
DELIMITER ;

DROP TRIGGER IF EXISTS after_shopping_cart_update;
DELIMITER //
CREATE TRIGGER after_shopping_cart_update
AFTER UPDATE ON shopping_cart
FOR EACH ROW
BEGIN
  -- Updating the order total, taking into account the change in the quantity or price of the product
  UPDATE `order`
  SET total = total - (OLD.price * OLD.count) + (NEW.price * NEW.count)
  WHERE id = OLD.order_id;
END;
//
DELIMITER ;

DROP TRIGGER IF EXISTS after_shopping_cart_delete;
DELIMITER //
CREATE TRIGGER after_shopping_cart_delete
AFTER DELETE ON shopping_cart
FOR EACH ROW
BEGIN
  -- Subtract the total cost of the product from the total field in the order table
  UPDATE `order`
  SET total = ROUND((total - (OLD.price * OLD.count)),2)
  WHERE id = OLD.order_id;
END;
//
DELIMITER ;

DELIMITER //
CREATE TRIGGER before_user_insert
BEFORE INSERT ON user
FOR EACH ROW
BEGIN
   -- Phone number format check
  IF NOT NEW.phone REGEXP '^[0-9]{9,12}$' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Invalid phone format: phone must contain 9 to 12 digits.';
  END IF;

  -- Checking the username format
  IF LENGTH(NEW.username) < 3 OR LENGTH(NEW.username) > 20 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Invalid username: length must be between 3 and 20 characters.';
  END IF;
END;
//
DELIMITER ;


DELIMITER //
CREATE TRIGGER before_user_update
BEFORE UPDATE ON user
FOR EACH ROW
BEGIN
    -- Phone number format check
  IF NEW.phone IS NOT NULL AND NOT NEW.phone REGEXP '^[0-9]{9,12}$' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Invalid phone format: phone must contain 9 to 12 digits.';
  END IF;

  -- Checking the username format
  IF NEW.username IS NOT NULL AND (LENGTH(NEW.username) < 3 OR LENGTH(NEW.username) > 20) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Invalid username: length must be between 3 and 20 characters.';
  END IF;
END;
//
DELIMITER ;

CREATE OR REPLACE ALGORITHM = MERGE
VIEW view_order_details
AS
SELECT 
    o.id AS order_id,
    u.id AS user_id,
    u.firstname AS first_name,
    u.lastname AS last_name,
    s.name AS status,
    d.address AS delivery_address,
    o.total AS total_amount,
    pm.name AS payment_method,
    ps.name AS payment_status
FROM `order` o
JOIN `user` u ON o.user_id = u.id
JOIN `order_status` s ON o.order_status_id = s.id
LEFT JOIN `delivery` d ON o.delivery_id = d.id
LEFT JOIN `payment` p ON o.payment_id = p.id
LEFT JOIN `payment_method` pm ON p.payment_method_id = pm.id
LEFT JOIN `payment_status` ps ON p.payment_status_id = ps.id;

CREATE OR REPLACE ALGORITHM = TEMPTABLE
VIEW view_users_statistics
AS
SELECT 
    u.id AS user_id,
    u.firstname AS first_name,
    u.lastname AS last_name,
    r.name AS role_name,
    COUNT(o.id) AS orders_count,
    ROUND(SUM(o.total),2) AS total_spent,
    ROUND(AVG(o.total),2) AS avg_order_value
FROM `user` u
JOIN `role` r ON u.role_id = r.id
LEFT JOIN `order` o ON u.id = o.user_id
GROUP BY u.id, u.firstname, u.lastname, r.name;

CREATE OR REPLACE ALGORITHM = MERGE
VIEW view_product_details AS
SELECT
    p.id AS product_id,
    p.name AS product_name,
    c.name AS category,
    b.name AS brand,
    p.price AS price,
    clr.name AS color,
    sz.name AS size,
    p.amount AS amount
FROM product p
LEFT JOIN `category` c ON p.category_id = c.id
LEFT JOIN `brand` b ON p.brand_id = b.id
LEFT JOIN `product_color` clr ON p.color_id = clr.id
LEFT JOIN `size` sz ON p.size_id = sz.id;

INSERT INTO `category` (`name`) VALUES
('T-shirt'),
('Jeans'), 
('Dress'), 
('Sneakers'), 
('Jacket'), 
('Sweatpants'), 
('Shirt'),
('Shorts'),
('Cap'),
('Sandals'),
('Coat'),
('Hat'),
('Sweater'),
('Blouse'),
('Shoes'),
('Skirt'),
('Swim Trunks'),
('Pajamas'),
('Trousers');

INSERT INTO `brand` (`name`, `country`) VALUES
('Adidas', 'Germany'),
('Levi''s', 'USA'),
('Zara', 'Spain'),
('Nike', 'USA'),
('North Face', 'USA'),
('Puma', 'Germany'),
('H&M', 'Sweden'),
('Under Armour', 'USA'),
('New Era', 'USA'),
('Birkenstock', 'Germany'),
('Calvin Klein', 'USA'),
('Tommy Hilfiger', 'USA'),
('GAP', 'USA'),
('Ralph Lauren', 'USA'),
('Clarks', 'UK'),
('New Balance', 'USA'),
('Mango', 'Spain'),
('Columbia', 'USA'),
('Speedo', 'UK'),
('Gucci', 'Italy');

INSERT INTO `product_color` (`name`) VALUES
('Green'),
('Blue'),
('Red'),
('Black'), 
('Gray'), 
('Light Blue'), 
('Brown'), 
('White'), 
('Pink'),
('Yellow'),
('Orange'),
('Purple'); 

INSERT INTO `size` (`name`) VALUES
('XXL'),
('S'),
('XL'),
('L'),
('M');

INSERT INTO `role` (`name`, `description`) 
VALUES 
('Operator', 'Can make changes to products, orders, users'),
('User', 'Can place orders'),
('Administrator', 'Full access to the entire DB');

INSERT INTO `gender` (`gender`) 
VALUES 
('Male'), ('Female');

INSERT INTO `order_status` (`name`, `description`) VALUES
('Preparing for shipment', 'Order is being processed and packaged'), 
('Ready for shipment', 'Order is ready for dispatch'),
('Awaiting courier', 'Order is waiting for the courier for delivery'),
('Being delivered', 'Order is in the process of delivery'),
('Courier reached destination', 'The courier has arrived at the delivery address'),
('Delivered', 'Order has been delivered to the recipient'),
('Canceled', 'The order has been canceled');

INSERT INTO `user` (`firstname`, `lastname`, `gender_id`, `birthday`, `phone`, `username`, `password`, `role_id`)
VALUES 
('Ivan', 'Petrov', 1, '1990-4-25', 1234567890, 'ivan.petrov', 'password123', 3),
('Olena', 'Koval', 2, '1985-12-30', 2345678901, 'olena.koval', 'securepass456', 1),
('Oleh', 'Vasylchenko', 1, '1995-07-14', 3456789012, 'oleg.vasil', 'oleg123vas456', 1),
('Andriy', 'Sydorenko', 1, '1988-11-20', 4567890123, 'andriy.sydorenko', 'pass1234', 2),
('Mariya', 'Ivanova', 2, '1992-03-18', 5678901234, 'mariya.ivanova', 'mypassword', 2),
('Oleksandr', 'Kravchuk', 1, '1987-09-22', 6789012345, 'oleksandr.kravchuk', 'alexpass', 2),
('Nataliya', 'Shevchenko', 2, '1993-12-02', 7890123456, 'nataliya.shevchenko', 'natalia123', 2),
('Dmytro', 'Klymenko', 1, '1990-05-30', 8901234567, 'dmytro.klymenko', 'dmytro2024', 2),
('Svitlana', 'Pavlenko', 2, '1985-07-10', 9012345678, 'svitlana.pavlenko', 'svitlana789', 2),
('Volodymyr', 'Tkachenko', 1, '1997-11-14', 1231231234, 'volodymyr.tkachenko', 'vlad456', 2),
('Halyna', 'Kovtun', 2, '1989-08-05', 2342342345, 'halyna.kovtun', 'halyna321', 2),
('Yuriy', 'Melnyk', 1, '2010-03-11', 3453453456, 'yuriy.melnyk', 'yuriy654', 2),
('Iryna', 'Honcharova', 2, '1999-12-31', 4564564567, 'iryna.goncharova', 'iryna987', 2),
('Ivan', 'Shevchenko', 1, '1983-06-15', 9546782345, 'ivan.shevchenko', 'ivanshev123', 2),
('Olena', 'Semenova', 2, '1990-02-20', 3129876543, 'olena.semenova', 'olenasem456', 2),
('Oleh', 'Hryhorov', 1, '1987-09-25', 7985432167, 'oleg.hryhorov', 'oleghry123', 2),
('Andriy', 'Marchenko', 1, '1985-05-05', 6459873120, 'andriy.marchenko', 'andriymar456', 2),
('Mariya', 'Kravchenko', 2, '1998-08-19', 5790455902, 'mariya.kravchenko', 'mariyakra789', 2),
('Oleksandr', 'Petrenko', 1, '1982-11-12', 9876543210, 'oleksandr.petr', 'olexpet123', 2),
('Nataliya', 'Tymoshenko', 2, '1989-04-22', 4567891234, 'nataliya.tymoshenko', 'natytymo456', 2),
('Dmytro', 'Boyko', 1, '1991-01-30', 5678912345, 'dmytro.boyko', 'dmytro1234', 2),
('Svitlana', 'Zaharova', 2, '1986-07-11', 7498143190, 'svitlana.zaharova', 'svitlana456', 2),
('Volodymyr', 'Chizh', 1, '1994-03-16', 8063176983, 'volodymyr.chizh', 'vladich456', 2),
('Halyna', 'Lyuba', 2, '1984-09-08', 8690674128, 'halyna.lyuba', 'halyna987', 2),
('Yuriy', 'Shevchuk', 1, '2000-02-05', 7510085991, 'yuriy.shevchuk', 'yuriy789', 2),
('Iryna', 'Kyslova', 2, '1995-07-12', 0124851974, 'iryna.kyslova', 'irynakysl123', 2),
('Leonid', 'Nykyforov', 1, '1986-01-25', 8590147421, 'leonid.nikiforov', 'leonidnik123', 2),
('Oksana', 'Parhomenko', 2, '1983-10-30', 8913781095, 'oksana.parhomenko', 'oksanaprh456', 2),
('Artem', 'Mazur', 1, '1992-06-18', 8481658016, 'artem.mazur', 'artemmaz456', 2),
('Valentyna', 'Ivaniuk', 2, '1990-01-28', 8091650167, 'valentyna.ivaniuk', 'valentyna1234', 2),
('Serhiy', 'Romanenko', 1, '1988-11-03', 5414174107, 'serhiy.romanenko', 'serhiyroma456', 2),
('Kateryna', 'Zhukova', 2, '1987-03-15', 8017651960, 'katerina.zhukova', 'katerinazhuk456', 2),
('Roman', 'Fedorov', 1, '1985-02-21', 4214712712, 'roman.fedorov', 'romanfer123', 2),
('Nataliya', 'Kostenko', 2, '1999-12-10', 8467109476, 'nataliya.kostenko', 'natyako456', 2),
('Dmytro', 'Savchenko', 1, '1993-07-07', 8505681159, 'dmytro.savchenko', 'dmytrosav123', 2),
('Svitlana', 'Bondarenko', 2, '1982-05-25', 5917508519, 'svitlana.bondarenko', 'svitlanabond456', 2),
('Maksym', 'Tkach', 1, '2002-08-10', 6719067541, 'maksym.tkach', 'maksymtkach123', 2),
('Olha', 'Mykhaylova', 2, '1985-12-30', 6591065519, 'olha.mykhaylova', 'olhamykh456', 2);

INSERT INTO `product` (`name`, `category_id`, `brand_id`, `price`, `color_id`, `size_id`, `amount`) VALUES
('Adidas Green T-shirt XXL', 1, 1, 19.99, 1, 1, 10),
('Levi''s Blue Jeans XXL', 2, 2, 59.99, 2, 1, 15),
('Zara Red Dress S', 3, 3, 39.99, 3, 2, 8),
('Nike Black Sneakers XL', 4, 4, 79.99, 4, 3, 12),
('North Face Green Jacket L', 5, 5, 129.99, 1, 4, 7),
('Puma Gray Sweatpants M', 6, 6, 49.99, 5, 5, 20),
('H&M Light Blue Shirt XXL', 7, 7, 24.99, 6, 1, 9),
('Under Armour Black Shorts XL', 8, 8, 29.99, 4, 3, 6),
('New Era Blue Cap M', 9, 9, 19.99, 2, 5, 10),
('Birkenstock Brown Sandals XXL', 10, 10, 49.99, 7, 1, 8),
('Calvin Klein Gray Coat XXL', 11, 11, 199.99, 5, 1, 5),
('Tommy Hilfiger Red Hat M', 12, 12, 14.99, 3, 5, 25),
('GAP Green Sweater L', 13, 13, 34.99, 1, 4, 11),
('Ralph Lauren White Blouse XXL', 14, 14, 89.99, 8, 1, 7),
('Clarks Black Shoes XL', 15, 15, 69.99, 4, 3, 14),
('New Balance Gray Sneakers M', 4, 16, 99.99, 5, 5, 18),
('Mango Blue Skirt S', 16, 17, 29.99, 2, 2, 10),
('Columbia Black Jacket XXL', 5, 18, 119.99, 4, 1, 6),
('Speedo Blue Swim Trunks XXL', 17, 19, 19.99, 2, 1, 22),
('Gucci Pink Pajamas XXL', 18, 20, 49.99, 9, 1, 9),
('Adidas Gray Trousers L', 19, 1, 44.99, 5, 4, 12),
('Puma Light Blue Dress M', 3, 6, 39.99, 6, 5, 9),
('Levi''s Red Jacket S', 5, 2, 129.99, 3, 2, 5),
('North Face Green Sneakers M', 4, 5, 79.99, 1, 5, 10),
('New Balance Black Sweatpants XL', 6, 16, 59.99, 4, 3, 8),
('Zara Blue T-shirt XXL', 1, 3, 19.99, 2, 1, 15),
('Under Armour Red Shirt L', 7, 8, 34.99, 3, 4, 7),
('Calvin Klein Green Shorts M', 8, 11, 29.99, 1, 5, 18),
('Birkenstock Gray Coat XL', 11, 10, 199.99, 5, 3, 6),
('GAP Blue Cap S', 9, 13, 24.99, 2, 2, 11),
('Ralph Lauren Red Sandals XXL', 10, 14, 49.99, 3, 1, 5),
('Tommy Hilfiger Green Pajamas M', 18, 12, 39.99, 1, 5, 10),
('Speedo Gray Skirt XXL', 16, 19, 34.99, 5, 1, 22),
('Columbia Light Blue Shoes L', 15, 18, 69.99, 6, 4, 13),
('H&M Black Blouse M', 14, 7, 24.99, 4, 5, 7),
('Adidas Red Sneakers XL', 4, 1, 99.99, 3, 3, 6),
('Nike Green Sweater L', 13, 4, 59.99, 1, 4, 8),
('Gucci Gray Jacket XXL', 5, 20, 179.99, 5, 1, 9),
('New Era Blue Swim Trunks S', 17, 9, 19.99, 2, 2, 15),
('Under Armour Red Hat M', 12, 8, 14.99, 3, 5, 25),
('Calvin Klein Green Dress S', 3, 11, 44.99, 1, 2, 9),
('Zara Gray Sweatpants L', 6, 3, 39.99, 5, 4, 12),
('Birkenstock Pink Pajamas XXL', 18, 10, 29.99, 9, 1, 10),
('Puma Light Blue Sneakers M', 4, 6, 79.99, 6, 5, 13),
('GAP Green Cap XL', 9, 13, 19.99, 1, 3, 7),
('Speedo Red Shirt S', 7, 19, 34.99, 3, 2, 5),
('Ralph Lauren Gray Shoes XXL', 15, 14, 69.99, 5, 1, 14),
('North Face Green Coat L', 11, 5, 159.99, 1, 4, 6),
('Adidas Blue Shorts M', 8, 1, 29.99, 2, 5, 10),
('Puma Black Jacket XXL', 5, 6, 129.99, 4, 1, 8),
('Levi''s Green Skirt S', 16, 2, 24.99, 1, 2, 11);


INSERT INTO `delivery` (`address`, `price`) 
VALUES
('1 Khreshchatyk St., Kyiv, 01001', 5.99),
('12 Shevchenka St., Lviv, 79000', 7.50),
('25 Peremohy Avenue, Kharkiv, 61000', 4.75),
('3 Soborna St., Odesa, 65000', 6.20),
('8 Franka St., Dnipro, 49000', 8.00),
('15 Hoholya St., Zaporizhzhia, 69000', 3.50),
('7 Svobody Avenue, Vinnytsia, 21000', 9.99),
('10 Kniazya Volodymyra St., Lutsk, 43000', 4.00),
('11 Haharina St., Rivne, 33000', 5.50),
('6 Dovzhenka St., Poltava, 36000', 7.80), 
('4 Lesi Ukrainky St., Chernihiv, 14000', 6.75), 
('9 Bandery St., Uzhhorod, 88000', 8.50), 
('18 Zhovtneva St., Kherson, 73000', 5.20), 
('2 Kalinina St., Sumy, 40000', 6.40), 
('5 Pushkina St., Mykolaiv, 54000', 7.10),
('13 Chaikovskoho St., Chernivtsi, 58000', 4.90), 
('14 Artema St., Ivano-Frankivsk, 76000', 9.00), 
('7 Tarasa Shevchenka St., Zhytomyr, 10000', 5.60), 
('22 Kyivska St., Ternopil, 46000', 7.75), 
('3 Vyshneva St., Kropyvnytskyi, 25000', 6.30), 
('8 Zelena St., Khmelnytskyi, 29000', 5.10), 
('17 Naberezhna St., Cherkasy, 18000', 7.40), 
('19 Luhova St., Bila Tserkva, 09100', 6.00), 
('21 Sadova St., Kamianets-Podilskyi, 32300', 4.80), 
('10 Pionerska St., Kremenchuk, 39600', 5.90), 
('12 Molodizhna St., Kryvyi Rih, 50000', 7.10), 
('23 Tsentralna St., Sloviansk, 84100', 6.50), 
('9 Druzhby St., Kramatorsk, 84300', 5.40), 
('16 Vesniana St., Uman, 20300', 4.70), 
('18 Kosmonavtiv St., Mukachevo, 89600', 6.90); 

INSERT INTO `payment_method` (`name`) VALUES
('Visa'),
('MasterCard'),
('PayPal'),
('Cash on delivery'),
('Cash in store');

INSERT INTO `payment_status` (`name`) VALUES
('Paid'),
('Pending review'),
('Requires payment');

INSERT INTO `payment` (`payment_method_id`, `payment_status_id`) VALUES
(1,1), (1,2), (1,3),
(2,1), (2,2), (2,3),
(3,1), (3,2), (3,3),
(4,1), (4,2), (4,3),
(5,1), (5,2), (5,3),

(1,1), (1,2), (1,3),
(2,1), (2,2), (2,3),
(3,1), (3,2), (3,3),
(4,1), (4,2), (4,3),
(5,1), (5,2), (5,3),

(1,1), (2,1), (3,1), (4,1), (5,1),
(1,2), (2,2), (3,2), (4,2), (5,2),
(1,3), (2,3), (3,3), (4,3), (5,3);


INSERT INTO `order` (`user_id`, `order_status_id`, `delivery_id`, `payment_id`, `user_wishes`) 
VALUES
(4, 3, 5, 1,'Cryptocurrency payment'),
(5, 1, 2, 2,'Via PayPal'),
(10, 4, NULL, NULL, NULL),
(6, 4, 8, 3, 'Need change from a large bill'),
(7, 2, 1, 4, NULL),
(8, 5, NULL, 5, 'Payment upon receipt of goods'),
(9, 6, 4, 6, NULL),
(5, 1, NULL, 7, NULL),
(10, 7, 3, 8, NULL),
(11, 1, NULL, 9, 'Cash payment in store'),
(12, 2, 7, 10, 'Payment via self-service terminal'),
(13, 3, 6, 11, 'Payment via e-wallet'),
(14, 4, 9, 12, 'Cryptocurrency payment'),
(9, 7, 29, 13, 'Payment via e-wallet'),
(15, 1, 10, 14, 'Payment via mobile app'),
(4, 6, 26, 15, 'Need change from a large bill'),
(16, 7, NULL, 16, 'Urgent delivery'),
(17, 2, 11, 17, 'Payment via QR code'),
(18, 5, NULL, 18, NULL),
(12, 2, NULL, 19, 'Delivery to my door'),
(13, 3, NULL, 20, 'Payment in installments'),
(19, 6, 12, 21, NULL),
(20, 3, NULL, 22, 'Call before delivery'),
(21, 7, 13, 23, 'Gift packaging'),
(22, 1, 14, 24, 'Payment in installments'),
(23, 4, 15, 25, NULL),
(7, 5, 28, 26, NULL),
(8, 2, NULL, 27, 'Delivery after 6:00 PM'),
(24, 2, 16, 28, 'Delivery after 6:00 PM'),
(25, 3, NULL, 29, NULL),
(26, 5, 17, 30, 'Payment by bank transfer'),
(27, 6, NULL, 31, NULL),
(28, 7, 18, 32, 'Check product availability'),
(29, 1, 19, 33, 'Payment via mobile app'),
(11, 6, 30, 34, 'Payment via self-service terminal'),
(30, 3, 20, 35, 'Delivery to your door'),
(31, 2, 21, 36, NULL),
(32, 6, NULL, 37, NULL),
(33, 4, 22, 38, 'Urgent delivery'),
(6, 3, 27, 39, 'Call before delivery'),
(34, 1, 23, 40, 'Cryptocurrency payment'),
(35, 5, NULL, 41, 'Via PayPal'),
(36, 2, 24, 42, NULL),
(37, 7, NULL, 43, 'Gift packaging'),
(38, 4, 25, 44, 'Payment upon receipt of goods'),
(14, 5, NULL, 45, NULL);

CALL add_shopping_cart(1, 3, 2);
CALL add_shopping_cart(1, 47, 1);
CALL add_shopping_cart(2, 7, 1);
CALL add_shopping_cart(2, 48, 2);
CALL add_shopping_cart(3, 12, 4);
CALL add_shopping_cart(3, 5, 1);
CALL add_shopping_cart(3, 49, 3);
CALL add_shopping_cart(4, 5, 3);
CALL add_shopping_cart(4, 50, 4);
CALL add_shopping_cart(5, 19, 5);
CALL add_shopping_cart(5, 51, 5);
CALL add_shopping_cart(6, 23, 3);
CALL add_shopping_cart(6, 1, 2);
CALL add_shopping_cart(7, 15, 1);
CALL add_shopping_cart(8, 9, 2);
CALL add_shopping_cart(9, 20, 4);
CALL add_shopping_cart(10, 17, 3);
CALL add_shopping_cart(11, 8, 1);
CALL add_shopping_cart(12, 13, 4);
CALL add_shopping_cart(13, 2, 2);
CALL add_shopping_cart(13, 4, 2);
CALL add_shopping_cart(14, 4, 3);
CALL add_shopping_cart(15, 6, 5);
CALL add_shopping_cart(16, 10, 1);
CALL add_shopping_cart(17, 14, 2);
CALL add_shopping_cart(18, 11, 4);
CALL add_shopping_cart(19, 16, 3);
CALL add_shopping_cart(20, 21, 2);
CALL add_shopping_cart(21, 18, 1);
CALL add_shopping_cart(22, 22, 5);
CALL add_shopping_cart(22, 2, 4);
CALL add_shopping_cart(23, 23, 2);
CALL add_shopping_cart(24, 25, 1);
CALL add_shopping_cart(25, 24, 2);
CALL add_shopping_cart(26, 26, 3);
CALL add_shopping_cart(27, 27, 1);
CALL add_shopping_cart(28, 28, 5);
CALL add_shopping_cart(29, 29, 4);
CALL add_shopping_cart(30, 30, 3);
CALL add_shopping_cart(31, 31, 1);
CALL add_shopping_cart(32, 32, 2);
CALL add_shopping_cart(33, 33, 4);
CALL add_shopping_cart(34, 34, 5);
CALL add_shopping_cart(35, 35, 1);
CALL add_shopping_cart(36, 36, 3);
CALL add_shopping_cart(37, 37, 2);
CALL add_shopping_cart(38, 38, 1);
CALL add_shopping_cart(39, 39, 4);
CALL add_shopping_cart(40, 40, 5);
CALL add_shopping_cart(41, 41, 3);
CALL add_shopping_cart(42, 42, 2);
CALL add_shopping_cart(42, 3, 1);
CALL add_shopping_cart(43, 43, 1);
CALL add_shopping_cart(44, 44, 4);
CALL add_shopping_cart(45, 45, 2);
CALL add_shopping_cart(45, 5, 1);
CALL add_shopping_cart(46, 46, 5);
