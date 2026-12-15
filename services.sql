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

