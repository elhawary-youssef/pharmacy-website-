CREATE DATABASE IF NOT EXISTS pharmacy CHARACTER SET utf8mb4;
USE pharmacy;
CREATE TABLE IF NOT EXISTS products (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(80) NOT NULL, category VARCHAR(20) NOT NULL, details VARCHAR(100) NOT NULL, price DECIMAL(8,2) NOT NULL, rx TINYINT(1) NOT NULL DEFAULT 0);
CREATE TABLE orders (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(60) NOT NULL, phone VARCHAR(15) NOT NULL, address VARCHAR(200) NOT NULL, total DECIMAL(10,2) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE order_items (order_id INT NOT NULL, product_id INT NOT NULL, qty INT NOT NULL, price DECIMAL(8,2) NOT NULL, PRIMARY KEY (order_id, product_id), FOREIGN KEY (order_id) REFERENCES orders(id), FOREIGN KEY (product_id) REFERENCES products(id));
CREATE TABLE prescriptions (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(60) NOT NULL, phone VARCHAR(15) NOT NULL, method VARCHAR(10) NOT NULL, file VARCHAR(80) NOT NULL, notes VARCHAR(500), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE messages (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(60) NOT NULL, email VARCHAR(100) NOT NULL, message VARCHAR(1000) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO products (name, category, details, price, rx) VALUES
('Paracetamol','pain','Pain relief - 500 mg',25,0),('Ibuprofen','pain','Pain relief - 400 mg',40,0),
('Amoxicillin','antibiotic','Antibiotic - 500 mg',85,1),('Cetirizine','allergy','Allergy - 10 mg',30,0),
('Metformin','diabetes','Diabetes - 850 mg',60,1),('Vitamin C','vitamin','Supplement - 1000 mg',70,0);
