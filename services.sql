CREATE DATABASE delivery_service;

SHOW DATABASES;

USE delivery_service;
CREATE TABLE couriers(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(10) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL CHECK( vehicle_type IN ('motorcycle', 'car')),
    description TEXT
);


USE delivery_service;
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

SHOW CREATE TABLE deliveries;