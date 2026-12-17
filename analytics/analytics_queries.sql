/*========================================================================
   ПРОЕКТ: Аналитика и нормализация данных интернет-аптеки
   ФАЙЛ: Сборник аналитических SQL-запросов (фильтрация, JOIN, агрегации)
   ==================================================================== */
 
/* -----------------------------------------------------------------------
   БЛОК 1. Базовая фильтрация и сортировка (WHERE, LIKE, ORDER BY)
   -------------------------------------------------------------------- */
 
-- Задача 1: Выгрузка всех доставленных заказов (сортировка от свежих к старым)

SELECT *
FROM dict_products
ORDER BY c3 ASC;

SELECT c2, c3
FROM dict_products
WHERE c1 = 104;

SELECT *
FROM dict_products
WHERE c3 LIKE '%обезболивающее%';

SELECT *
FROM orders
WHERE status = 'Доставлен'
ORDER BY order_date DESC;

SELECT *
FROM dict_addresses
WHERE streets LIKE '%ул.%';

SELECT *
FROM order_items
WHERE quantity > 3
AND price_per_unit > 500;

SELECT
    o.order_id,
    o.order_date,
    c.client_name
FROM orders AS o
LEFT JOIN dict_client AS c
    ON o.client_id = c.id_client;

SELECT
    oi.order_id,
    p.product_name,
    p.product_form,
    oi.quantity
FROM order_items AS oi
JOIN dict_product AS p
    ON oi.product_id = p.id_product;

SELECT
    o.order_id,
    c.client_name,
    a.citys AS city,
    o.status
FROM orders AS o
JOIN dict_client AS c
    ON o.client_id = c.id_client
JOIN dict_addresses AS a
    ON o.address_id = a.id;

SELECT
    client_id,
    COUNT(order_id) AS orders_count
FROM orders
GROUP BY client_id;

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM order_items AS oi
JOIN dict_product AS p
    ON oi.product_id = p.id_product
GROUP BY p.product_name
ORDER BY total_quantity DESC;
ОТРАБОТКА .
SELECT
    order_id,
    SUM(quantity * price_per_unit) AS total_sum
FROM order_items
GROUP BY order_id
ORDER BY order_id;

SELECT
    c.client_name,
    SUM(oi.quantity) AS total_quantity
FROM orders AS o
JOIN dict_client AS c
    ON o.client_id = c.id_client
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY c.client_name
HAVING SUM(oi.quantity) > 10
ORDER BY total_quantity DESC;
