# Database Documentation

Деректер қорының схемасы бастапқы және сыртқы кілттермен байланысқан 17 кестеден тұрады.

| № | Кесте | Мақсаты | Негізгі өрістер |
|---|---|---|---|
| 1 | `branches` | Мейрамхана желісінің филиалдары | `branch_id` (PK), `name`, `city`, `address` |
| 2 | `customers` | Клиенттер базасы және бонустық жүйе | `customer_id` (PK), `full_name`, `phone` (UNIQUE), `loyalty_points` |
| 3 | `tables` | Филиалдардағы үстелдер | `table_id` (PK), `branch_id` (FK), `table_number`, `capacity`, `status` |
| 4 | `reservations` | Үстелдерді брондау | `reservation_id` (PK), `customer_id` (FK), `table_id` (FK), `reservation_time` |
| 5 | `categories` | Мәзір санаттары | `category_id` (PK), `name`, `description` |
| 6 | `menu_items` | Мәзір позициялары | `item_id` (PK), `category_id` (FK), `name`, `price`, `is_available` |
| 7 | `suppliers` | Өнім жеткізушілер | `supplier_id` (PK), `name`, `contact_person`, `phone` |
| 8 | `ingredients` | Ингредиенттер анықтамалығы | `ingredient_id` (PK), `supplier_id` (FK), `name`, `unit` |
| 9 | `recipes` | Тағамдардың технологиялық карталары | `recipe_id` (PK), `item_id` (FK), `ingredient_id` (FK), `quantity_required` |
| 10 | `inventory` | Филиал қоймаларындағы қалдықтар | `inventory_id` (PK), `branch_id` (FK), `ingredient_id` (FK), `stock_quantity` |
| 11 | `stock_movements` | Қоймадағы кіріс және шығыс журналы | `movement_id` (PK), `branch_id` (FK), `ingredient_id` (FK), `movement_type` |
| 12 | `employees` | Филиал қызметкерлері | `employee_id` (PK), `branch_id` (FK), `full_name`, `role`, `salary` |
| 13 | `orders` | Клиенттердің тапсырыстары | `order_id` (PK), `branch_id` (FK), `customer_id` (FK), `employee_id` (FK), `total_amount` |
| 14 | `order_items` | Әр тапсырыстың құрамы | `order_item_id` (PK), `order_id` (FK), `item_id` (FK), `quantity`, `price_at_order` |
| 15 | `payments` | Төлем операциялары | `payment_id` (PK), `order_id` (FK), `payment_method`, `amount` |
| 16 | `deliveries` | Тапсырыстарды жеткізу деректері | `delivery_id` (PK), `order_id` (FK), `courier_id` (FK), `delivery_address` |
| 17 | `customer_feedback` | Қонақтардың пікірлері мен бағалары | `feedback_id` (PK), `order_id` (FK), `customer_id` (FK), `rating` (1–5) |

## Тұтастық шектеулері
- Сыртқы кілттер (`FOREIGN KEY`) барлық 17 кесте арасындағы байланыс тұтастығын сақтайды.
- `menu_items` кестесіндегі `CHECK (price > 0)` тағам бағасының нөлден үлкен болуын тексереді.
- `customer_feedback` кестесіндегі `CHECK (rating BETWEEN 1 AND 5)` бағаны 1 мен 5 аралығында шектейді.
- `customers` кестесіндегі `phone` өрісінің `UNIQUE` шектеуі қайталанатын клиент жазбаларының алдын алады.