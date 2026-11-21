# Лабораторна робота 5. Аналіз плану виконання запиту (EXPLAIN)

**База даних:** `office_supplies_store`
**Таблиця:** `products`

## Досліджуваний запит

```sql
SELECT * FROM `products` WHERE `name` = 'Jinhao X450';
```

Запит виконує пошук товару за назвою. На початку колонка `name` не була проіндексована.

## План виконання ДО оптимізації

```sql
EXPLAIN SELECT * FROM `products` WHERE `name` = 'Jinhao X450';
```

| id | select_type | table    | type | possible_keys | key  | key_len | ref  | rows | Extra       |
|----|-------------|----------|------|---------------|------|---------|------|------|-------------|
| 1  | SIMPLE      | products | ALL  | NULL          | NULL | NULL    | NULL | 10   | Using where |

## Оптимізація

```sql
CREATE INDEX `idx_products_name` ON `products` (`name`);
```

## План виконання ПІСЛЯ оптимізації

```sql
EXPLAIN SELECT * FROM `products` WHERE `name` = 'Jinhao X450';
```

| id | select_type | table    | type | possible_keys     | key               | key_len | ref   | rows | Extra                 |
|----|-------------|----------|------|-------------------|-------------------|---------|-------|------|-----------------------|
| 1  | SIMPLE      | products | ref  | idx_products_name | idx_products_name | 1022    | const | 1    | Using index condition |

## Порівняння

| Параметр      | ДО          | ПІСЛЯ                 |
|---------------|-------------|-----------------------|
| type          | ALL         | ref                   |
| possible_keys | NULL        | idx_products_name     |
| key           | NULL        | idx_products_name     |
| ref           | NULL        | const                 |
| rows          | 10          | 1                     |
| Extra         | Using where | Using index condition |

## Висновок

До створення індексу СУБД виконувала повне сканування таблиці (`type = ALL`): переглядала всі рядки `products` і для кожного перевіряла умову `WHERE` (`Using where`), оскільки жодного придатного індексу не було (`possible_keys = NULL`).

Після створення індексу `idx_products_name` планувальник запитів почав використовувати його (`key = idx_products_name`). Тип доступу змінився на `ref`, тобто пошук за індексом по конкретному значенню (`ref = const`). Кількість рядків, які СУБД має переглянути, зменшилась з 10 до 1. Позначка `Using index condition` означає, що умова фільтрації перевіряється на рівні індексу.

На невеликій таблиці різниця в часі майже непомітна. Проте на таблицях із тисячами й мільйонами рядків заміна повного сканування на пошук за індексом суттєво прискорює виконання запиту, бо кількість прочитаних рядків зменшується в рази.