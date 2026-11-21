-- =====================================================
-- Бізнес-операція: оформлення замовлення
-- Покупець: Віктор Павленко (user_id = 22)
-- Товари: Pilot Metropolitan (id = 11) x 2 шт.
--         Leuchtturm1917 A5 Dot Grid (id = 7) x 1 шт.
-- =====================================================

-- 1. Залишки товарів "ДО"
SELECT `id`, `name`, `price`, `stock_quantity`
FROM `products`
WHERE `id` IN (7, 11);

-- 2. Починаємо транзакцію
START TRANSACTION;

-- 3. Створюємо нове замовлення
INSERT INTO `orders` (`user_id`, `status`, `created_at`)
VALUES (22, 'pending', NOW());

-- 4. Запам'ятовуємо id щойно створеного замовлення
SET @new_order_id = LAST_INSERT_ID();

-- 5. Додаємо позиції замовлення (ціна береться з таблиці products)
INSERT INTO `order_items` (`order_id`, `product_id`, `quantity`, `price_at_purchase`)
SELECT @new_order_id, `id`, 2, `price`
FROM `products`
WHERE `id` = 11;

INSERT INTO `order_items` (`order_id`, `product_id`, `quantity`, `price_at_purchase`)
SELECT @new_order_id, `id`, 1, `price`
FROM `products`
WHERE `id` = 7;

-- 6. Зменшуємо залишки товарів на складі
UPDATE `products`
SET `stock_quantity` = `stock_quantity` - 2
WHERE `id` = 11;

UPDATE `products`
SET `stock_quantity` = `stock_quantity` - 1
WHERE `id` = 7;

-- 7. Підтверджуємо всі зміни разом
COMMIT;

-- 8. Перевіряємо результат "ПІСЛЯ"
SELECT * FROM `orders` WHERE `id` = @new_order_id;

SELECT * FROM `order_items` WHERE `order_id` = @new_order_id;

SELECT `id`, `name`, `price`, `stock_quantity`
FROM `products`
WHERE `id` IN (7, 11);