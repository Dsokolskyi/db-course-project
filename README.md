# db-course-project
Виконання лабораторних робіт з предмету ОЗБД.

## Лабораторна робота 2
* Створено директорію зі скриптами: `/lab-work-02/`
* Додано файл DDL-скрипта для створення бази даних: `1_create_schema.sql`
* Додано файли DML-скриптів для наповнення таблиць тестовими даними:
  * `2_populate_data_users.sql`
  * `3_populate_data_categories.sql`
  * `4_populate_data_products.sql`
  * `5_populate_data_orders.sql`
  * `6_populate_data_orders_items.sql`

## Лабораторна робота 3
* Створено директорію зі скриптами: `/lab-work-03/`
* Додано файл DML-скрипта для модифікації даних (INSERT, UPDATE, DELETE): `lab_3_DML.sql`
* Додано файли DQL-скриптів із запитами для вибірки даних (SELECT):
  * `lab_3_DQL.sql` — основні запити
  * `lab_3_DQL_extra.sql` — додаткові запити
## Лабораторна робота 4
* Створено директорію зі скриптами: `/lab-work-04/`
* Додано DDL/DML-скрипти для створення об'єктів:
  * `lab_4_view.sql` — створення представлення `v_Detailed_Orders`
  * `lab_4_procedure.sql` — створення процедури `sp_AddNewProduct`
  * `lab_4_trigger.sql` — створення тригера `trg_Products_BeforeUpdate`
* Додано файли із тестами та перевірками скріптів.
## Лабораторна робота 5
* Створено директорію зі скриптами: `/lab-work-05/`
* Додано скрипти управління транзакціями:
  * `lab_5_commit.sql` — демонстрація успішної транзакції (COMMIT)
  * `lab_5_rollback.sql` — демонстрація відкату транзакції (ROLLBACK)
  * `lab_5_business_transaction.sql` — бізнес-транзакція оформлення замовлення
* Додано скрипти створення індексів:
  * `lab_5_index.sql` — створення індексу `idx_users_name`
  * `lab_5_explain.sql` — аналіз запиту за допомогою EXPLAIN та створення індексу `idx_products_name`
* Додано файл аналізу планів виконання запиту: `4_explain_analysis.md`
## Лабораторна робота 6
* Створено директорію зі скриптами: `/lab-work-06/`
* Додано DCL-скрипти управління доступом:
  * `lab_6_basic_dcl.sql` — створення користувача `web_client` з правом `SELECT` на таблицю `Products`
  * `lab_6_security.sql` — політика мінімальних привілеїв для користувача `app_backend`
  * `lab_6_security_test.sql` — перевірка дозволених і заборонених операцій від імені `app_backend`
* Додано скрипти SQL/JSON:
  * `lab_6_basic_json.sql` — формування JSON-об'єкта з даними користувача (`JSON_OBJECT`)
  * `lab_6_complex_json.sql` — вкладений JSON із даними клієнта та масивом його замовлень (`JSON_OBJECT` + `JSON_ARRAYAGG`)
