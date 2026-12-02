SELECT c.name AS category_name, ROUND(AVG(m.price), 2) AS avg_price, COUNT(m.item_id) AS items_count
FROM categories c
LEFT JOIN menu_items m ON c.category_id = m.category_id
GROUP BY c.category_id, c.name;

SELECT payment_method, COUNT(*) AS payments_count, SUM(amount) AS total_paid
FROM payments
GROUP BY payment_method
HAVING SUM(amount) > 10000;