DROP DATABASE delivery_service;

SHOW DATABASES;
CREATE DATABASE services_DB;

SHOW DATABASES;

USE services_DB;
DROP TABLE couriers;
CREATE TABLE couriers(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(10) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL CHECK( vehicle_type IN ('motorcycle', 'car')),
    description TEXT
);


USE services_DB;

DROP TABLE deliveries;
CREATE TABLE deliveries(
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(100) NOT NULL,
    description TEXT,
    amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK( status IN ('pending', 'delivered')),
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);

SHOW TABLES;

DESCRIBE couriers;

DESCRIBE deliveries;


USE services_DB;


--je vais insérer au minimum 6 livreurs dans couriers.
INSERT INTO couriers(name, phone, vehicle_type)
VALUES
('LOLA', '0675439821', 'car'),
('Sara', '9075325489', 'car'),
('Hafssa', '1234567890', 'motorcycle'),
('Walid', '987654320', 'car'),
('Reda', '5668734233', 'car'),
('HAHA', '1234567', 'motorcycle');

SELECT * FROM couriers;

USE services_DB;
INSERT INTO deliveries(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-001', 'Delivery of clothes', 120.00, 'delivered', '2026-12-01', 1),
('ORD-002', 'Food delivery', 85.50, 'pending', '2026-12-02', 2),
('ORD-003', 'Electronics package', 450.00, 'delivered', '2026-12-03', 3),
('ORD-004', 'Books delivery', 95.00, 'pending', '2026-12-04', 4),
('ORD-005', 'Shoes delivery', 230.00, 'delivered', '2026-12-05', 5),
('ORD-006', 'Cosmetics package', 150.00, 'pending', '2026-12-06', 6),
('ORD-007', 'Laptop delivery', 7500.00, 'delivered', '2026-12-07', 1),
('ORD-008', 'Restaurant order', 110.00, 'delivered', '2026-12-08', 2),
('ORD-009', 'Phone accessories', 200.00, 'pending', '2026-12-09', 3),
('ORD-010', 'Clothing package', 320.00, 'delivered', '2026-12-10', 4),
('ORD-011', 'Perfume delivery', 550.00, 'pending', '2026-12-11', 5),
('ORD-012', 'Grocery delivery', 180.00, 'delivered', '2026-12-12', 6),
('ORD-013', 'Watch delivery', 900.00, 'pending', '2026-12-13', 1),
('ORD-014', 'Pizza order', 75.00, 'delivered', '2026-12-14', 2),
('ORD-015', 'Computer accessories', 650.00, 'pending', '2026-12-15', 3),
('ORD-016', 'Furniture package', 1200.00, 'delivered', '2026-12-16', 4),
('ORD-017', 'Makeup products', 280.00, 'pending', '2026-12-17', 5),
('ORD-018', 'Sports equipment', 430.00, 'delivered', '2026-12-18', 6),
('ORD-019', 'Headphones delivery', 800.00, 'delivered', '2026-12-19', 1),
('ORD-020', 'Cake delivery', 160.00, 'pending', '2026-12-20', 2),
('ORD-021', 'Tablet delivery', 3200.00, 'delivered', '2026-12-21', 3),
('ORD-022', 'School supplies', 140.00, 'pending', '2026-12-22', 4),
('ORD-023', 'Handbag delivery', 670.00, 'delivered', '2026-12-23', 5),
('ORD-024', 'Flower delivery', 100.00, 'pending', '2026-12-24', 6),
('ORD-025', 'Camera delivery', 4500.00, 'delivered', '2026-12-25', 1),
('ORD-026', 'Sandwich order', 65.00, 'pending', '2026-12-26', 2),
('ORD-027', 'Gaming accessories', 1100.00, 'delivered', '2026-12-27', 3),
('ORD-028', 'Jacket delivery', 390.00, 'pending', '2026-12-28', 4),
('ORD-029', 'Skincare products', 240.00, 'delivered', '2026-12-29', 5),
('ORD-030', 'Home decoration', 580.00, 'pending', '2026-12-30', 6);

SELECT * FROM deliveries;