SELECT 
    o.order_id,
    b.name AS branch_name,
    COALESCE(c.full_name, 'Гость без регистрации') AS customer_name,
    e.full_name AS employee_name,
    o.order_type,
    o.status,
    o.total_amount
FROM orders o
JOIN branches b ON o.branch_id = b.branch_id
LEFT JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id;

SELECT 
    oi.order_id,
    m.name AS dish_name,
    oi.quantity,
    oi.price_at_order,
    (oi.quantity * oi.price_at_order) AS line_total
FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
ORDER BY oi.order_id;