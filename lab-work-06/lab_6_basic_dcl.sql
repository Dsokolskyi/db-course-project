-- Лабораторна робота 6. Базовий рівень
-- Створення користувача та надання йому однієї привілеї

-- 0. Видаляємо користувача, якщо він уже існує (щоб скрипт можна було запускати повторно)
DROP USER IF EXISTS 'web_client'@'localhost';

-- 1. Створюємо нового користувача 'web_client'
-- Він зможе підключатися тільки з локального комп'ютера ('localhost')
CREATE USER 'web_client'@'localhost' IDENTIFIED BY 'secure_pass_123';

-- 2. Надаємо йому право ТІЛЬКИ ЧИТАТИ (SELECT) дані
-- з таблиці Products. До інших таблиць доступу не буде.
GRANT SELECT ON `Products` TO 'web_client'@'localhost';

-- 3. Оновлюємо таблиці привілеїв, щоб зміни вступили в силу миттєво
FLUSH PRIVILEGES;

-- 4. Перевірка: які права має користувач
SHOW GRANTS FOR 'web_client'@'localhost';