SELECT 
    m.item_id,
    m.name AS dish_name,
    c.name AS category_name,
    SUM(oi.quantity) AS total_sold_qty,
    SUM(oi.quantity * oi.price_at_order) AS total_revenue
FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
JOIN categories c ON m.category_id = c.category_id
GROUP BY m.item_id, m.name, c.name
ORDER BY total_sold_qty DESC, total_revenue DESC;

SELECT 
    b.branch_id,
    b.name AS branch_name,
    b.city,
    COUNT(o.order_id) AS orders_count,
    COALESCE(SUM(o.total_amount), 0) AS total_revenue,
    COALESCE(ROUND(AVG(o.total_amount), 2), 0) AS avg_check
FROM branches b
LEFT JOIN orders o ON b.branch_id = o.branch_id
GROUP BY b.branch_id, b.name, b.city
ORDER BY total_revenue DESC;

SELECT 
    EXTRACT(HOUR FROM created_at)::INT AS order_hour,
    COUNT(order_id) AS orders_count,
    SUM(total_amount) AS hourly_revenue
FROM orders
GROUP BY EXTRACT(HOUR FROM created_at)
ORDER BY orders_count DESC, order_hour ASC;

SELECT 
    b.name AS branch_name,
    i.name AS ingredient_name,
    s.name AS supplier_name,
    s.phone AS supplier_phone,
    inv.stock_quantity,
    inv.min_threshold,
    i.unit,
    CASE 
        WHEN inv.stock_quantity = 0 THEN 'Закончился'
        ELSE 'Ниже минимума'
    END AS stock_status
FROM inventory inv
JOIN branches b ON inv.branch_id = b.branch_id
JOIN ingredients i ON inv.ingredient_id = i.ingredient_id
JOIN suppliers s ON i.supplier_id = s.supplier_id
WHERE inv.stock_quantity <= inv.min_threshold
ORDER BY inv.stock_quantity ASC;