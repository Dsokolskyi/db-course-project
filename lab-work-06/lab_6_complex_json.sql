-- Лабораторна робота 6. Підвищений рівень
-- Клієнт №1 і масив усіх його замовлень одним JSON-документом

SELECT
    JSON_OBJECT(
        'client_id',      u.`id`,
        'client_name',    u.`name`,
        'client_email',   u.`email`,
        'orders_count',   COUNT(o.`id`),
        'orders_history', JSON_ARRAYAGG(
            JSON_OBJECT(
                'order_id', o.`id`,
                'status',   o.`status`,
                'date',     o.`created_at`
            )
        )
    ) AS client_full_data
FROM
    `Users` AS u
JOIN
    `Orders` AS o ON o.`user_id` = u.`id`
WHERE
    u.`id` = 1
GROUP BY
    u.`id`, u.`name`, u.`email`;