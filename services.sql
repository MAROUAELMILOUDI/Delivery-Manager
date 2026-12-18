--je vais créer une base de données nommée delivery_service.
CREATE DATABASE delivery_service;

SHOW DATABASES;

USE delivery_service;
DROP TABLE couriers;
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
    order_reference VARCHAR(100) UNIQUE NOT NULL,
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


USE delivery_service;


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

USE delivery_service;

INSERT INTO deliveries(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-001', 'Delivery of clothes', 120.00, 'delivered', '2026-01-01', 1),
('ORD-002', 'Food delivery', 85.50, 'pending', '2026-07-02', 2),
('ORD-003', 'Electronics package', 450.00, 'delivered', '2026-04-03', 3),
('ORD-004', 'Books delivery', 95.00, 'pending', '2026-12-04', 4),
('ORD-005', 'Shoes delivery', 230.00, 'delivered', '2026-11-05', 5),
('ORD-006', 'Cosmetics package', 150.00, 'pending', '2026-10-06', 6),
('ORD-007', 'Laptop delivery', 7500.00, 'delivered', '2026-09-07', 1),
('ORD-008', 'Restaurant order', 110.00, 'delivered', '2026-08-08', 2),
('ORD-009', 'Phone accessories', 200.00, 'pending', '2026-05-09', 3),
('ORD-010', 'Clothing package', 320.00, 'delivered', '2026-06-10', 4),
('ORD-011', 'Perfume delivery', 550.00, 'pending', '2026-02-11', 5),
('ORD-012', 'Grocery delivery', 180.00, 'delivered', '2026-01-12', 6),
('ORD-013', 'Watch delivery', 900.00, 'pending', '2026-12-13', 1),
('ORD-014', 'Pizza order', 75.00, 'delivered', '2026-09-14', 2),
('ORD-015', 'Computer accessories', 650.00, 'pending', '2026-03-15', 3),
('ORD-016', 'Furniture package', 1200.00, 'delivered', '2026-10-16', 4),
('ORD-017', 'Makeup products', 280.00, 'pending', '2026-05-17', 5),
('ORD-018', 'Sports equipment', 430.00, 'delivered', '2026-11-18', 6),
('ORD-019', 'Headphones delivery', 800.00, 'delivered', '2026-04-19', 1),
('ORD-020', 'Cake delivery', 160.00, 'pending', '2026-07-20', 2),
('ORD-021', 'Tablet delivery', 3200.00, 'delivered', '2026-08-21', 3),
('ORD-022', 'School supplies', 140.00, 'pending', '2026-02-22', 4),
('ORD-023', 'Handbag delivery', 670.00, 'delivered', '20USE delivery_service;26-12-23', 5),
('ORD-024', 'Flower delivery', 100.00, 'pending', '2026-06-24', 6),
('ORD-025', 'Camera delivery', 4500.00, 'delivered', '2026-11-25', 1),
('ORD-026', 'Sandwich order', 65.00, 'pending', '2026-10-26', 2),
('ORD-027', 'Gaming accessories', 1100.00, 'delivered', '2026-08-27', 3),
('ORD-028', 'Jacket delivery', 390.00, 'pending', '2026-04-28', 4),
('ORD-029', 'Skincare products', 240.00, 'delivered', '2026-03-29', 5),
('ORD-030', 'Home decoration', 580.00, 'pending', '2026-04-30', 6);


-- je vais afficher toutes les livraisons enregistrées.
SELECT * FROM deliveries;

--je vais modifier une livraison existante
UPDATE deliveries
SET amount = '300.99' , status = 'delivered'
WHERE id = 36;

SELECT * FROM deliveries;

--je vais supprimer une livraison existante.
DELETE FROM deliveries WHERE id = 36;

SELECT * FROM deliveries;

-- je vais afficher uniquement les livraisons en attente
SELECT * FROM deliveries WHERE status = 'pending';


--je vais afficher uniquement les livraisons effectuées.
SELECT * FROM deliveries WHERE status = 'delivered';

--je vais rechercher les livraisons dont le montant dépasse 500 DH.
SELECT * FROM deliveries WHERE amount > 500.00;

--je vais afficher les livraisons effectuées entre deux dates.
SELECT * FROM deliveries WHERE delivery_date BETWEEN '2026-04-01' AND '2026-04-30';

--je vais rechercher les livraisons associées à un livreur précis.
SELECT * FROM deliveries WHERE courier_id = 1;

--je vais rechercher les livraisons dont la description contient un mot précis.
SELECT * FROM deliveries WHERE description LIKE '%Furniture%';


-- je vais afficher toute
--je vais afficher les livraisons triées par date ou par montant.
SELECT * FROM deliveries
ORDER BY amount DESC;


--je vais afficher les 5 livraisons ayant les montants les plus élevés.
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;

--je vais afficher les 10 dernières livraisons enregistrées.
SELECT * FROM deliveries
ORDER BY order_reference DESC
LIMIT 10;

--je vais calculer le montant total des livraisons.
SELECT SUM(amount) FROM deliveries;

-- je vais calculer le montant total des livraisons effectuées.
SELECT SUM(amount) 
FROM deliveries
WHERE status = 'delivered';

--je vais calculer le montant total des livraisons en attente.
SELECT SUM(amount) 
FROM deliveries
WHERE status = 'pending';

--je vais calculer le nombre total de livraisons.
SELECT COUNT(*) FROM deliveries;

--je vais calculer le montant moyen des livraisons.
SELECT AVG(amount) FROM deliveries;

--je vais identifier la livraison ayant le montant le plus élevé.
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 1;

--je vais identifier la livraison ayant le montant le moins élevé.
SELECT * FROM deliveries
ORDER BY amount ASC
LIMIT 1;

--je vais calculer le montant total des livraisons effectuées pendant un mois précis.
SELECT SUM(amount) FROM deliveries WHERE delivery_date BETWEEN '2026-04-01' AND '2026-04-30' AND status IN('delivered');


--je vais calculer le nombre total des livraisons effectuées pendant un mois précis.
SELECT COUNT(*) FROM deliveries 
WHERE delivery_date 
BETWEEN '2026-12-01' AND '2026-12-30' 
AND status IN('delivered');

--je vais afficher chaque livraison avec le nom du livreur responsable en utilisant une jointure.
USE delivery_service;
SELECT 
couriers.name, 
deliveries.order_reference
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id
ORDER BY deliveries.courier_id ASC;

--je vais afficher tous les livreurs avec le nombre de livraisons associées, y compris ceux qui n'ont effectué aucune livraison.
SELECT 
couriers.name, 
deliveries.courier_id,
COUNT(deliveries.order_reference) AS total_deliveries
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id
GROUP BY couriers.id, couriers.name
ORDER BY total_deliveries DESC;

--je vais identifier les livreurs qui n'ont encore effectué aucune livraison.
SELECT DISTINCT
couriers.name, 
deliveries.courier_id
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id AND deliveries.status = 'pending';

--je vais calculer le montant total des livraisons pour chaque livreur.
USE delivery_service;
SELECT 
couriers.name, 
deliveries.courier_id,
SUM(deliveries.amount) AS total_deliveries_amount
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id
GROUP BY couriers.id, couriers.name
ORDER BY total_deliveries_amount DESC;

--   je vais calculer le nombre de livraisons effectuées par chaque livreur.
USE delivery_service;
SELECT DISTINCT
couriers.name, 
deliveries.courier_id,
count(deliveries.status) AS total_deliveries
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id AND deliveries.status = 'delivered'
GROUP BY couriers.id, couriers.name
ORDER BY total_deliveries DESC;

--je vais identifier les livreurs dont le montant total des livraisons dépasse 5 000 DH.
USE delivery_service;
SELECT
couriers.name, 
deliveries.courier_id,
SUM(deliveries.amount) AS total_deliveries_amount
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id
GROUP BY couriers.id, couriers.name
HAVING total_deliveries_amount > 5000
ORDER BY total_deliveries_amount DESC;

--je vais identifier le mois pendant lequel le montant total des livraisons était le plus élevé.
USE delivery_service;
SELECT
MONTH(deliveries.delivery_date) AS mois,
SUM(deliveries.amount) AS total_deliveries_amount
FROM deliveries
GROUP BY mois
ORDER BY total_deliveries_amount DESC
LIMIT 1;

--je vais afficher les livraisons dont le montant est supérieur à la moyenne des livraisons.
USE delivery_service;
SELECT
order_reference, 
amount
FROM deliveries
WHERE amount > ( SELECT AVG(amount) FROM deliveries)
ORDER BY amount DESC;

--je vais comparer le montant total des livraisons entre deux mois différents.
USE delivery_service;
SELECT
MONTH(deliveries.delivery_date) AS month,
SUM(deliveries.amount) AS total_deliveries_amount
FROM deliveries
WHERE MONTH(deliveries.delivery_date) IN(1, 2)
GROUP BY MONTH(deliveries.delivery_date);