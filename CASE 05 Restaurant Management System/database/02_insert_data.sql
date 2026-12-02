INSERT INTO branches (name, city, address, phone) VALUES
('Qazaq Gourmet Esentai', 'Алматы', 'пр. Аль-Фараби, 77/8', '+7 727 311 00 01'),
('Qazaq Gourmet Dostyk', 'Алматы', 'пр. Достык, 111', '+7 727 311 00 02'),
('Qazaq Gourmet Abu Dhabi Plaza', 'Астана', 'ул. Сыганак, 60/5', '+7 717 255 00 03');

INSERT INTO customers (full_name, phone, email, loyalty_points) VALUES
('Алибек Нурланов', '+7 701 111 22 33', 'alibek.n@example.kz', 450),
('Динара Серикова', '+7 702 222 33 44', 'dinara.s@example.kz', 820),
('Тимур Касымов', '+7 705 333 44 55', 'timur.k@example.kz', 190),
('Айгерим Оспанова', '+7 707 444 55 66', 'aigerim.o@example.kz', 640),
('Максат Ибраев', '+7 777 555 66 77', 'maksat.i@example.kz', 120);

INSERT INTO tables (branch_id, table_number, capacity, status) VALUES
(1, 1, 2, 'available'),
(1, 2, 4, 'available'),
(1, 3, 6, 'occupied'),
(2, 1, 2, 'available'),
(2, 2, 4, 'reserved'),
(3, 1, 4, 'available');

INSERT INTO reservations (customer_id, table_id, reservation_time, guests_count, status) VALUES
(1, 2, '2026-12-02 19:00:00', 4, 'confirmed'),
(2, 5, '2026-12-02 20:00:00', 3, 'confirmed'),
(3, 1, '2026-12-01 18:30:00', 2, 'completed'),
(4, 4, '2026-12-01 21:00:00', 2, 'cancelled');

INSERT INTO categories (name, description) VALUES
('Горячие блюда', 'Авторские мясные и рыбные блюда'),
('Стейки и гриль', 'Премиальная говядина и блюда на открытом огне'),
('Десерты', 'Фирменная выпечка и десерты'),
('Напитки', 'Домашние лимонады, чай и кофе');

INSERT INTO menu_items (category_id, name, price, is_available) VALUES
(2, 'Рибай Прайм 300г', 18500.00, TRUE),
(1, 'Филе миньон с трюфельным пюре', 16200.00, TRUE),
(1, 'Лосось на пару с цитрусовым соусом', 12900.00, TRUE),
(3, 'Шоколадный фондант с пломбиром', 4200.00, TRUE),
(4, 'Облепиховый лимонад', 2400.00, TRUE);

INSERT INTO suppliers (name, contact_person, phone) VALUES
('Prime Meat Supply', 'Арман Токтаров', '+7 701 900 11 22'),
('Oceanic Foods', 'Елена Ким', '+7 702 900 22 33'),
('AgroFresh Market', 'Данияр Садыков', '+7 705 900 33 44');

INSERT INTO ingredients (supplier_id, name, unit) VALUES
(1, 'Говядина рибай', 'кг'),
(1, 'Говяжья вырезка', 'кг'),
(2, 'Филе лосося', 'кг'),
(3, 'Картофель', 'кг'),
(3, 'Облепиха', 'кг'),
(3, 'Темный шоколад', 'кг');

INSERT INTO recipes (item_id, ingredient_id, quantity_required) VALUES
(1, 1, 0.300),
(2, 2, 0.250),
(2, 4, 0.200),
(3, 3, 0.220),
(4, 6, 0.120),
(5, 5, 0.150);

INSERT INTO inventory (branch_id, ingredient_id, stock_quantity, min_threshold) VALUES
(1, 1, 12.500, 5.000),
(1, 2, 1.200, 3.000),
(1, 3, 6.400, 4.000),
(1, 4, 25.000, 10.000),
(1, 5, 0.800, 2.000),
(1, 6, 4.500, 2.000),
(2, 1, 3.100, 5.000),
(2, 2, 7.000, 3.000),
(2, 3, 5.500, 4.000),
(3, 1, 9.000, 5.000),
(3, 3, 1.500, 4.000);

INSERT INTO stock_movements (branch_id, ingredient_id, movement_type, quantity, movement_date) VALUES
(1, 1, 'IN', 15.000, '2026-12-01 09:00:00'),
(1, 1, 'OUT', 2.500, '2026-12-01 19:30:00'),
(1, 2, 'OUT', 1.800, '2026-12-01 20:15:00'),
(2, 1, 'IN', 8.000, '2026-12-01 10:00:00'),
(2, 1, 'OUT', 4.900, '2026-12-01 21:00:00');

INSERT INTO employees (branch_id, full_name, role, salary) VALUES
(1, 'Даулет Ахметов', 'Менеджер', 450000.00),
(1, 'Амина Жумагалиева', 'Официант', 240000.00),
(1, 'Руслан Ержанов', 'Повар', 380000.00),
(1, 'Ержан Молдабаев', 'Курьер', 220000.00),
(2, 'Сабина Кенжебаева', 'Официант', 245000.00),
(2, 'Азамат Нургалиев', 'Повар', 390000.00),
(3, 'Мадина Тулегенова', 'Менеджер', 460000.00),
(3, 'Нурсултан Бектасов', 'Официант', 250000.00);

INSERT INTO orders (branch_id, customer_id, employee_id, table_id, order_type, status, total_amount, created_at) VALUES
(1, 1, 2, 3, 'dine_in', 'completed', 37000.00, '2026-12-01 19:15:00'),
(1, 2, 2, 1, 'dine_in', 'completed', 20400.00, '2026-12-01 19:40:00'),
(1, 3, 4, NULL, 'delivery', 'completed', 15300.00, '2026-12-01 20:10:00'),
(2, 4, 5, 4, 'dine_in', 'completed', 22700.00, '2026-12-01 19:25:00'),
(2, 5, 5, 5, 'dine_in', 'cooking', 18500.00, '2026-12-02 18:50:00'),
(3, 1, 8, 6, 'dine_in', 'completed', 31400.00, '2026-12-01 20:30:00');

INSERT INTO order_items (order_id, item_id, quantity, price_at_order) VALUES
(1, 1, 2, 18500.00),
(2, 2, 1, 16200.00),
(2, 4, 1, 4200.00),
(3, 3, 1, 12900.00),
(3, 5, 1, 2400.00),
(4, 1, 1, 18500.00),
(4, 4, 1, 4200.00),
(5, 1, 1, 18500.00),
(6, 2, 1, 16200.00),
(6, 3, 1, 12900.00),
(6, 5, 1, 2300.00);

INSERT INTO payments (order_id, payment_method, amount, paid_at) VALUES
(1, 'Kaspi QR', 37000.00, '2026-12-01 20:30:00'),
(2, 'Card', 20400.00, '2026-12-01 20:45:00'),
(3, 'Kaspi QR', 15300.00, '2026-12-01 21:00:00'),
(4, 'Cash', 22700.00, '2026-12-01 20:50:00'),
(6, 'Card', 31400.00, '2026-12-01 21:40:00');

INSERT INTO deliveries (order_id, courier_id, delivery_address, delivery_status) VALUES
(3, 4, 'г. Алматы, мкр. Самал-2, д. 58', 'delivered');

INSERT INTO customer_feedback (order_id, customer_id, rating, comment) VALUES
(1, 1, 5, 'Идеальная прожарка рибая и быстрый сервис'),
(2, 2, 5, 'Очень вкусный фондант и приятная атмосфера'),
(3, 3, 4, 'Доставили вовремя, лосось горячий'),
(4, 4, 5, 'Отличный вечер в филиале на Достык');