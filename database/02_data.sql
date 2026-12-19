-- 02_data.sql : sample data + INSERT / UPDATE / DELETE demonstrations
-- Run AFTER 01_schema.sql. Re-runnable: it empties the tables first.

TRUNCATE TABLE deliveries, payments, order_items, orders,
               menu_items, restaurants, customers RESTART IDENTITY CASCADE;

-- ===== SECTION 1: INSERT (parents first, children later) =====

-- 1.1 customers (12 rows; ids 11 and 12 never order)
INSERT INTO customers (full_name, email, phone, city, address, registered_at) VALUES
('Ayse Demir',      'ayse.demir@example.com',      '+90 533 555 0101', 'Kyrenia',   '12 Ataturk St, Kyrenia',      '2026-08-01 10:00'),
('Mehmet Kaya',     'mehmet.kaya@example.com',     '+90 533 555 0102', 'Nicosia',   '45 Kyrenia Ave, Nicosia',     '2026-08-03 11:30'),
('Elena Georgiou',  'elena.georgiou@example.com',  '+90 533 555 0103', 'Kyrenia',   '8 Harbour Rd, Kyrenia',       '2026-08-05 09:15'),
('John Smith',      'john.smith@example.com',      '+90 533 555 0104', 'Famagusta', '27 Salamis Rd, Famagusta',    '2026-08-10 14:00'),
('Fatma Yilmaz',    'fatma.yilmaz@example.com',    '+90 533 555 0105', 'Nicosia',   '3 Dereboyu St, Nicosia',      '2026-08-12 16:45'),
('Andreas Christou','andreas.christou@example.com','+90 533 555 0106', 'Kyrenia',   '19 Lapta Rd, Kyrenia',        '2026-08-15 12:20'),
('Sara Hassan',     'sara.hassan@example.com',     '+90 533 555 0107', 'Nicosia',   '61 Inonu Blvd, Nicosia',      '2026-08-20 18:05'),
('Can Ozturk',      'can.ozturk@example.com',      '+90 533 555 0108', 'Famagusta', '14 Mare Monte Rd, Famagusta', '2026-08-25 13:40'),
('Maria Ioannou',   'maria.ioannou@example.com',   '+90 533 555 0109', 'Kyrenia',   '33 Bellapais Rd, Kyrenia',    '2026-09-01 10:10'),
('David Brown',     'david.brown@example.com',     '+90 533 555 0110', 'Nicosia',   '90 Ledra St, Nicosia',        '2026-09-04 15:30'),
('Zeynep Arslan',   'zeynep.arslan@example.com',   '+90 533 555 0111', 'Kyrenia',   '5 Ozanköy Rd, Kyrenia',      '2026-11-02 09:00'),
('Omar Khalil',     'omar.khalil@example.com',     '+90 533 555 0112', 'Famagusta', '71 Karakol St, Famagusta',    '2026-11-10 17:25');

-- 1.2 restaurants (6 rows; restaurant 6 is inactive and has no orders)
INSERT INTO restaurants (name, cuisine_type, city, rating, is_active, opened_date) VALUES
('Kyrenia Kebab House', 'Turkish',       'Kyrenia',   4.5, true,  '2019-05-10'),
('Bella Napoli',        'Italian',       'Nicosia',   4.3, true,  '2020-03-15'),
('Sushi Garden',        'Japanese',      'Nicosia',   4.6, true,  '2021-07-01'),
('Burger Barn',         'American',      'Famagusta', 4.0, true,  '2018-11-20'),
('Green Bowl',          'Healthy',       'Kyrenia',   4.2, true,  '2022-04-05'),
('Spice Route',         'Indian',        'Nicosia',   3.8, false, '2017-09-30');

-- 1.3 menu_items (30 rows)
INSERT INTO menu_items (restaurant_id, item_name, category, price, is_available) VALUES
(1, 'Adana Kebab Plate',      'Main',    12.50, true),
(1, 'Chicken Shish',          'Main',    11.00, true),
(1, 'Lahmacun',               'Main',     6.50, true),
(1, 'Mixed Meze',             'Starter',  8.00, true),
(1, 'Baklava',                'Dessert',  4.50, true),
(1, 'Ayran',                  'Drink',    2.00, true),
(2, 'Margherita Pizza',       'Main',     9.50, true),
(2, 'Pepperoni Pizza',        'Main',    11.00, true),
(2, 'Spaghetti Carbonara',    'Main',    10.50, true),
(2, 'Tiramisu',               'Dessert',  5.00, true),
(2, 'Garlic Bread',           'Starter',  4.00, true),
(3, 'Salmon Nigiri Set',      'Main',    14.00, true),
(3, 'California Roll',        'Main',     9.00, true),
(3, 'Miso Soup',              'Starter',  3.50, true),
(3, 'Dragon Roll',            'Main',    13.50, true),
(3, 'Green Tea Ice Cream',    'Dessert',  4.00, true),
(4, 'Classic Burger',         'Main',     8.50, true),
(4, 'Cheeseburger',           'Main',     9.50, true),
(4, 'Fries',                  'Side',     3.50, true),
(4, 'Chocolate Milkshake',    'Drink',    5.00, true),
(4, 'Chicken Wings',          'Starter',  7.50, false),
(5, 'Quinoa Power Bowl',      'Main',    10.00, true),
(5, 'Avocado Salad',          'Main',     8.50, true),
(5, 'Fresh Orange Juice',     'Drink',    4.00, true),
(5, 'Veggie Wrap',            'Main',     7.50, true),
(5, 'Fruit Cup',              'Dessert',  4.50, true),
(6, 'Chicken Tikka Masala',   'Main',    12.00, true),
(6, 'Garlic Naan',            'Side',     3.00, true),
(6, 'Lamb Biryani',           'Main',    13.50, true),
(6, 'Mango Lassi',            'Drink',    4.00, true);

-- 1.4 orders (25 rows; each order uses items of its own restaurant)
INSERT INTO orders (customer_id, restaurant_id, order_date, status, delivery_address) VALUES
(1, 1, '2026-09-05 19:10', 'Delivered', '12 Ataturk St, Kyrenia'),
(2, 2, '2026-09-08 20:30', 'Delivered', '45 Kyrenia Ave, Nicosia'),
(3, 3, '2026-09-12 13:15', 'Delivered', '8 Harbour Rd, Kyrenia'),
(4, 4, '2026-09-15 18:45', 'Delivered', '27 Salamis Rd, Famagusta'),
(1, 5, '2026-09-20 12:30', 'Delivered', '12 Ataturk St, Kyrenia'),
(5, 1, '2026-09-25 21:00', 'Cancelled', '3 Dereboyu St, Nicosia'),
(6, 1, '2026-10-02 19:40', 'Delivered', '19 Lapta Rd, Kyrenia'),
(2, 3, '2026-10-05 20:10', 'Delivered', '45 Kyrenia Ave, Nicosia'),
(7, 2, '2026-10-09 18:20', 'Delivered', '61 Inonu Blvd, Nicosia'),
(3, 5, '2026-10-14 13:05', 'Delivered', '8 Harbour Rd, Kyrenia'),
(8, 4, '2026-10-18 22:00', 'Delivered', '14 Mare Monte Rd, Famagusta'),
(1, 1, '2026-10-22 19:25', 'Delivered', '12 Ataturk St, Kyrenia'),
(9, 3, '2026-10-27 20:50', 'Delivered', '33 Bellapais Rd, Kyrenia'),
(4, 2, '2026-11-03 19:00', 'Delivered', '27 Salamis Rd, Famagusta'),
(10,4, '2026-11-07 21:15', 'Cancelled', '90 Ledra St, Nicosia'),
(2, 2, '2026-11-11 18:35', 'Delivered', '45 Kyrenia Ave, Nicosia'),
(6, 5, '2026-11-16 12:45', 'Delivered', '19 Lapta Rd, Kyrenia'),
(7, 3, '2026-11-20 20:20', 'Delivered', '61 Inonu Blvd, Nicosia'),
(1, 3, '2026-11-24 19:55', 'Delivered', '12 Ataturk St, Kyrenia'),
(9, 1, '2026-12-01 13:30', 'Delivered', '33 Bellapais Rd, Kyrenia'),
(3, 1, '2026-12-06 20:05', 'Delivered', '8 Harbour Rd, Kyrenia'),
(5, 2, '2026-12-10 19:15', 'Preparing', '3 Dereboyu St, Nicosia'),
(8, 4, '2026-12-13 18:50', 'Preparing', '14 Mare Monte Rd, Famagusta'),
(10,5, '2026-12-14 12:20', 'Pending',   '90 Ledra St, Nicosia'),
(4, 4, '2026-12-14 20:00', 'Pending',   '27 Salamis Rd, Famagusta');

-- 1.5 order_items (unit_price = menu price at the time of the order)
INSERT INTO order_items (order_id, item_id, quantity, unit_price) VALUES
(1, 1, 2, 12.50), (1, 6, 2, 2.00),  (1, 5, 1, 4.50),
(2, 7, 1, 9.50),  (2, 9, 1, 10.50), (2, 10, 1, 5.00),
(3, 12, 1, 14.00),(3, 14, 1, 3.50), (3, 16, 1, 4.00),
(4, 17, 2, 8.50), (4, 19, 2, 3.50), (4, 20, 1, 5.00),
(5, 22, 1, 10.00),(5, 24, 1, 4.00),
(6, 2, 1, 11.00), (6, 3, 1, 6.50),
(7, 1, 1, 12.50), (7, 2, 1, 11.00), (7, 4, 1, 8.00), (7, 6, 2, 2.00),
(8, 15, 1, 13.50),(8, 13, 2, 9.00), (8, 14, 2, 3.50),
(9, 8, 2, 11.00), (9, 11, 1, 4.00),
(10, 23, 1, 8.50),(10, 25, 1, 7.50),(10, 26, 1, 4.50),
(11, 18, 2, 9.50),(11, 19, 1, 3.50),
(12, 3, 3, 6.50), (12, 6, 3, 2.00),
(13, 12, 2, 14.00),(13, 16, 2, 4.00),
(14, 7, 1, 9.50), (14, 11, 1, 4.00),(14, 10, 1, 5.00),
(15, 17, 1, 8.50),(15, 20, 1, 5.00),
(16, 9, 2, 10.50),(16, 7, 1, 9.50),
(17, 22, 2, 10.00),(17, 24, 2, 4.00),
(18, 15, 2, 13.50),(18, 14, 1, 3.50),
(19, 13, 1, 9.00),(19, 12, 1, 14.00),
(20, 1, 1, 12.50),(20, 4, 1, 8.00), (20, 5, 2, 4.50),
(21, 2, 2, 11.00),(21, 3, 2, 6.50),
(22, 8, 1, 11.00),(22, 9, 1, 10.50),(22, 11, 1, 4.00),
(23, 17, 1, 8.50),(23, 18, 1, 9.50),(23, 20, 2, 5.00),
(24, 25, 1, 7.50),(24, 24, 1, 4.00),
(25, 18, 1, 9.50),(25, 19, 2, 3.50);

-- 1.6 payments (one per order; amount = sum of quantity * unit_price)
INSERT INTO payments (order_id, method, status, amount, paid_at) VALUES
(1,  'Card',          'Paid',     33.50, '2026-09-05 19:10'),
(2,  'Cash',          'Paid',     25.00, '2026-09-08 21:05'),
(3,  'Online Wallet', 'Paid',     21.50, '2026-09-12 13:15'),
(4,  'Card',          'Paid',     29.00, '2026-09-15 18:45'),
(5,  'Online Wallet', 'Paid',     14.00, '2026-09-20 12:30'),
(6,  'Card',          'Refunded', 17.50, '2026-09-25 21:00'),
(7,  'Cash',          'Paid',     35.50, '2026-10-02 20:20'),
(8,  'Card',          'Paid',     38.50, '2026-10-05 20:10'),
(9,  'Online Wallet', 'Paid',     26.00, '2026-10-09 18:20'),
(10, 'Cash',          'Paid',     20.50, '2026-10-14 13:50'),
(11, 'Card',          'Paid',     22.50, '2026-10-18 22:00'),
(12, 'Card',          'Paid',     25.50, '2026-10-22 19:25'),
(13, 'Online Wallet', 'Paid',     36.00, '2026-10-27 20:50'),
(14, 'Cash',          'Paid',     18.50, '2026-11-03 19:50'),
(15, 'Card',          'Failed',   13.50, NULL),
(16, 'Card',          'Paid',     30.50, '2026-11-11 18:35'),
(17, 'Online Wallet', 'Paid',     28.00, '2026-11-16 12:45'),
(18, 'Card',          'Paid',     30.50, '2026-11-20 20:20'),
(19, 'Online Wallet', 'Paid',     23.00, '2026-11-24 19:55'),
(20, 'Cash',          'Paid',     29.50, '2026-12-01 14:15'),
(21, 'Card',          'Paid',     35.00, '2026-12-06 20:05'),
(22, 'Card',          'Paid',     25.50, '2026-12-10 19:15'),
(23, 'Cash',          'Pending',  28.00, NULL),
(24, 'Online Wallet', 'Pending',  11.50, NULL),
(25, 'Cash',          'Pending',  16.50, NULL);

-- 1.7 deliveries (21 rows; no delivery for cancelled or still-pending orders)
INSERT INTO deliveries (order_id, driver_name, status, assigned_at, delivered_at, estimated_minutes) VALUES
(1,  'Murat Aksoy',      'Delivered',  '2026-09-05 19:20', '2026-09-05 19:55', 40),
(2,  'Nikos Papadakis',  'Delivered',  '2026-09-08 20:40', '2026-09-08 21:05', 30),
(3,  'Ali Rahimi',       'Delivered',  '2026-09-12 13:25', '2026-09-12 14:05', 30),
(4,  'Costas Demetriou', 'Delivered',  '2026-09-15 18:55', '2026-09-15 19:30', 35),
(5,  'Murat Aksoy',      'Delivered',  '2026-09-20 12:40', '2026-09-20 13:00', 25),
(7,  'Murat Aksoy',      'Delivered',  '2026-10-02 19:50', '2026-10-02 20:20', 30),
(8,  'Nikos Papadakis',  'Delivered',  '2026-10-05 20:20', '2026-10-05 21:10', 35),
(9,  'Ali Rahimi',       'Delivered',  '2026-10-09 18:30', '2026-10-09 18:58', 30),
(10, 'Murat Aksoy',      'Delivered',  '2026-10-14 13:15', '2026-10-14 13:50', 30),
(11, 'Costas Demetriou', 'Delivered',  '2026-10-18 22:10', '2026-10-18 22:45', 35),
(12, 'Murat Aksoy',      'Delivered',  '2026-10-22 19:35', '2026-10-22 20:05', 30),
(13, 'Nikos Papadakis',  'Delivered',  '2026-10-27 21:00', '2026-10-27 21:55', 35),
(14, 'Ali Rahimi',       'Delivered',  '2026-11-03 19:10', '2026-11-03 19:50', 40),
(16, 'Ali Rahimi',       'Delivered',  '2026-11-11 18:45', '2026-11-11 19:20', 35),
(17, 'Murat Aksoy',      'Delivered',  '2026-11-16 12:55', '2026-11-16 13:15', 25),
(18, 'Nikos Papadakis',  'Delivered',  '2026-11-20 20:30', '2026-11-20 21:10', 30),
(19, 'Costas Demetriou', 'Delivered',  '2026-11-24 20:05', '2026-11-24 20:40', 35),
(20, 'Murat Aksoy',      'Delivered',  '2026-12-01 13:40', '2026-12-01 14:15', 40),
(21, 'Murat Aksoy',      'Delivered',  '2026-12-06 20:15', '2026-12-06 20:50', 35),
(22, 'Nikos Papadakis',  'On the Way', '2026-12-10 19:25', NULL, 30),
(23, 'Costas Demetriou', 'Assigned',   '2026-12-13 19:00', NULL, 30);

-- ===== SECTION 2: UPDATE (permanent changes) =====

-- 2.1 Price increase. Old order_items keep their original unit_price (12.50).
UPDATE menu_items SET price = 13.00
WHERE restaurant_id = 1 AND item_name = 'Adana Kebab Plate';

-- 2.2 Rating correction.
UPDATE restaurants SET rating = 4.4 WHERE name = 'Bella Napoli';

-- ===== SECTION 3: temporary demo (INSERT -> UPDATE -> DELETE of a test customer) =====
-- Leaves the database exactly as it was before this section.

-- 3.1 INSERT a test customer (registered_at uses its DEFAULT)
INSERT INTO customers (full_name, email, phone, city, address)
VALUES ('Leyla Sari', 'leyla.sari@example.com', '+90 533 555 0113', 'Kyrenia', '5 Girne Blvd, Kyrenia');

-- 3.2 INSERT her order (status and order_date use their DEFAULTs)
INSERT INTO orders (customer_id, restaurant_id, delivery_address)
SELECT customer_id, 5, address FROM customers WHERE email = 'leyla.sari@example.com';

-- 3.3 INSERT the order line; unit_price is copied from the menu
INSERT INTO order_items (order_id, item_id, quantity, unit_price)
SELECT o.order_id, m.item_id, 2, m.price
FROM orders o
JOIN customers c   ON c.customer_id = o.customer_id
JOIN menu_items m  ON m.restaurant_id = o.restaurant_id
WHERE c.email = 'leyla.sari@example.com' AND m.item_name = 'Quinoa Power Bowl';

-- 3.4 INSERT the payment (status uses its DEFAULT 'Pending')
INSERT INTO payments (order_id, method, amount)
SELECT o.order_id, 'Card', 20.00
FROM orders o JOIN customers c ON c.customer_id = o.customer_id
WHERE c.email = 'leyla.sari@example.com';

-- 3.5 UPDATE: order is being prepared and the payment is completed
UPDATE orders SET status = 'Preparing'
WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'leyla.sari@example.com');

UPDATE payments SET status = 'Paid', paid_at = now()
WHERE order_id IN (SELECT o.order_id FROM orders o JOIN customers c ON c.customer_id = o.customer_id
                   WHERE c.email = 'leyla.sari@example.com');

-- 3.6 DELETE: children first, then parents (foreign keys require this order)
DELETE FROM payments
WHERE order_id IN (SELECT o.order_id FROM orders o JOIN customers c ON c.customer_id = o.customer_id
                   WHERE c.email = 'leyla.sari@example.com');
DELETE FROM order_items
WHERE order_id IN (SELECT o.order_id FROM orders o JOIN customers c ON c.customer_id = o.customer_id
                   WHERE c.email = 'leyla.sari@example.com');
DELETE FROM orders
WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'leyla.sari@example.com');
DELETE FROM customers WHERE email = 'leyla.sari@example.com';

-- ===== SECTION 4: verification (row counts per table) =====
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'restaurants', COUNT(*) FROM restaurants
UNION ALL SELECT 'menu_items',  COUNT(*) FROM menu_items
UNION ALL SELECT 'orders',      COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments',    COUNT(*) FROM payments
UNION ALL SELECT 'deliveries',  COUNT(*) FROM deliveries;