INSERT INTO reservations (customer_id, table_id, reservation_time, guests_count, status)
VALUES (1, 1, '2026-12-03 19:30:00', 2, 'confirmed');

UPDATE tables
SET status = 'reserved'
WHERE table_id = 1;

UPDATE menu_items
SET price = CASE
    WHEN item_id = 5 THEN 2500.00
    ELSE price
END
WHERE item_id = 5;

INSERT INTO orders (branch_id, customer_id, employee_id, table_id, order_type, status, total_amount)
VALUES (1, 2, 2, 2, 'dine_in', 'new', 0);

INSERT INTO order_items (order_id, item_id, quantity, price_at_order)
SELECT currval(pg_get_serial_sequence('orders', 'order_id')), 4, 2, price
FROM menu_items WHERE item_id = 4;

UPDATE orders
SET status = 'cooking'
WHERE order_id = currval(pg_get_serial_sequence('orders', 'order_id'));

UPDATE inventory inv
SET stock_quantity = GREATEST(0, inv.stock_quantity - (r.quantity_required * oi.quantity))
FROM order_items oi
JOIN recipes r ON oi.item_id = r.item_id
WHERE oi.order_id = 1
  AND inv.ingredient_id = r.ingredient_id
  AND inv.branch_id = (SELECT branch_id FROM orders WHERE order_id = 1);

INSERT INTO stock_movements (branch_id, ingredient_id, movement_type, quantity)
SELECT o.branch_id, r.ingredient_id, 'OUT', r.quantity_required * oi.quantity
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN recipes r ON oi.item_id = r.item_id
WHERE oi.order_id = 1;

UPDATE orders o
SET total_amount = COALESCE((
    SELECT SUM(oi.quantity * oi.price_at_order)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
), 0)
WHERE o.order_id = 6;

SELECT ROUND(AVG(total_amount), 2) AS avg_order_check
FROM orders
WHERE status = 'completed';

DELETE FROM reservations
WHERE status = 'cancelled' AND reservation_time < NOW();