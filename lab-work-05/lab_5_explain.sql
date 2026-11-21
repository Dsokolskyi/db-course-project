-- 1. План виконання ДО створення індексу
EXPLAIN SELECT * FROM `products` WHERE `name` = 'Jinhao X450';

-- 2. Створюємо індекс для колонки, що використовується у WHERE
CREATE INDEX `idx_products_name` ON `products` (`name`);

-- 3. План виконання ПІСЛЯ створення індексу
EXPLAIN SELECT * FROM `products` WHERE `name` = 'Jinhao X450';