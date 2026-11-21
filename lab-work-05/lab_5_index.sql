-- 1. Створюємо індекс
-- idx_users_name - ім'я індексу
-- ON `users` (`name`) - таблиця та колонка, яку індексуємо
CREATE INDEX `idx_users_name` ON `users` (`name`);