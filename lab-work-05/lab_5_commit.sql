-- 1. Дивимося на ціну "ДО"
SELECT * FROM `products` WHERE `id` = 3;

-- 2. Починаємо транзакцію
START TRANSACTION;

-- 3. Виконуємо нашу DML-операцію
UPDATE `products`
SET `price` = 420.00 -- Нова ціна
WHERE `id` = 3;

-- 4. Завершуємо транзакцію ТА ЗБЕРІГАЄМО ЗМІНИ
COMMIT;

-- 5. Дивимося на ціну "ПІСЛЯ"
SELECT * FROM `products` WHERE `id` = 3;