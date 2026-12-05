-- Лабораторна робота 6. Підвищений рівень
-- Політика мінімальних привілеїв для користувача 'app_backend'

-- 0. Видаляємо користувача, якщо він уже існує (для повторного запуску)
DROP USER IF EXISTS 'app_backend'@'localhost';

-- 1. Створюємо користувача 'app_backend'
CREATE USER 'app_backend'@'localhost' IDENTIFIED BY 'pass_secure_456';

-- 2. Дозволяємо ТІЛЬКИ ЧИТАТИ товари та категорії
-- (щоб показувати їх на сайті)
GRANT SELECT ON `Products`   TO 'app_backend'@'localhost';
GRANT SELECT ON `Categories` TO 'app_backend'@'localhost';

-- 3. Дозволяємо ТІЛЬКИ ЧИТАТИ користувачів, і лише потрібні стовпці.
-- Стовпець password_hash навмисно не надається
GRANT SELECT (`id`, `name`, `email`, `registration_date`) ON `Users` TO 'app_backend'@'localhost';

-- 4. Дозволяємо ЧИТАТИ ТА СТВОРЮВАТИ замовлення
-- (але не видаляти і не редагувати!)
GRANT SELECT, INSERT ON `Orders`      TO 'app_backend'@'localhost';
GRANT SELECT, INSERT ON `Order_Items` TO 'app_backend'@'localhost';

-- 5. Застосовуємо зміни
FLUSH PRIVILEGES;

-- 6. Перевірка наданих прав
SHOW GRANTS FOR 'app_backend'@'localhost';