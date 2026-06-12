-- insert_data.sql

USE dmart;

INSERT INTO customers (full_name, email, phone, city) VALUES
('Ravi Kumar',    'ravi@gmail.com',    '9876543210', 'Mumbai'),
('Meena Patel',   'meena@gmail.com',   '9823456781', 'Pune'),
('Suresh Rao',    'suresh@gmail.com',  '9812345678', 'Bangalore'),
('Kavitha Nair',  'kavitha@gmail.com', '9734567890', 'Chennai'),
('Deepak Sharma', 'deepak@gmail.com',  '9654321098', 'Hyderabad');

INSERT INTO products (name, category, price, stock) VALUES
('Aashirvaad Atta 5kg',       'Groceries',    249.00, 100),
('Amul Milk 1L',              'Dairy',         62.00, 200),
('Coca Cola 2L',              'Beverages',     90.00, 150),
('Lays Classic 90g',          'Snacks',        20.00, 250),
('Colgate MaxFresh 150g',     'Personal Care', 89.00, 120),
('Surf Excel 1kg',            'Household',    149.00, 130),
('Amul Butter 500g',          'Dairy',        275.00,  60),
('Britannia Marie Gold 250g', 'Snacks',        30.00, 180);

INSERT INTO orders (customer_id, product_id, quantity, order_date, total_amount) VALUES
(1, 1, 1, '2025-03-10', 249.00),
(1, 2, 2, '2025-03-10', 124.00),
(2, 3, 1, '2025-03-15',  90.00),
(2, 6, 1, '2025-03-15', 149.00),
(3, 1, 1, '2025-04-02', 249.00),
(3, 7, 1, '2025-04-02', 275.00),
(4, 5, 2, '2025-05-05', 178.00),
(4, 4, 3, '2025-05-05',  60.00),
(5, 3, 2, '2025-05-18', 180.00),
(1, 8, 2, '2025-06-01',  60.00);
