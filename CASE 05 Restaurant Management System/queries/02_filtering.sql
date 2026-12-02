SELECT name, price
FROM menu_items
WHERE price > 10000 AND is_available = TRUE;

SELECT full_name, phone, loyalty_points
FROM customers
WHERE loyalty_points BETWEEN 200 AND 700;

SELECT order_id, status, total_amount
FROM orders
WHERE status IN ('completed', 'cooking');

SELECT full_name, phone
FROM customers
WHERE full_name ILIKE '%али%';