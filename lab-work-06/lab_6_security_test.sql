-- Лабораторна робота 6. Тестування привілеїв
-- Виконується від імені app_backend. Кожен запит запускати окремо (Cmd+Enter)

-- ===== ДОЗВОЛЕНО =====

-- Тест А1. Читання товарів
SELECT * FROM `Products`;

-- Тест А2. Створення нового замовлення
INSERT INTO `Orders` (`user_id`, `status`) VALUES (1, 'pending');

-- ===== ЗАБОРОНЕНО (має бути помилка доступу) =====

-- Тест Б1. Видалення товару
DELETE FROM `Products` WHERE `id` = 1;

-- Тест Б2. Зміна ціни товару
UPDATE `Products` SET `price` = 1.00 WHERE `id` = 1;

-- Тест Б3. Читання хешів паролів
SELECT `password_hash` FROM `Users`;