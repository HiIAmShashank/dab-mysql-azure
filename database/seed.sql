-- Sample data for MySQL database
USE SalesLT;

-- Insert ProductCategories
INSERT INTO ProductCategory (Name) VALUES
('Bikes'),
('Components'),
('Clothing'),
('Accessories');

INSERT INTO ProductCategory (ParentProductCategoryID, Name) VALUES
(1, 'Mountain Bikes'),
(1, 'Road Bikes'),
(2, 'Wheels'),
(2, 'Brakes'),
(3, 'Jerseys'),
(3, 'Shorts'),
(4, 'Helmets'),
(4, 'Bottles and Cages');

-- Insert ProductModels
INSERT INTO ProductModel (Name, CatalogDescription) VALUES
('Mountain-100', 'High-performance mountain bike for serious riders'),
('Road-150', 'Lightweight road bike for racing and touring'),
('HL Road Frame', 'High-quality aluminum road frame'),
('Mountain Frame', 'Durable mountain bike frame'),
('Sport Jersey', 'Comfortable cycling jersey'),
('Racing Helmet', 'Lightweight racing helmet');

-- Insert Products
INSERT INTO Product (Name, ProductNumber, Color, StandardCost, ListPrice, Size, Weight, ProductCategoryID, ProductModelID, SellStartDate) VALUES
('Mountain-100 Black, 42', 'BK-M82B-42', 'Black', 1898.0944, 3374.99, '42', 20.77, 5, 1, '2008-04-30 00:00:00'),
('Mountain-100 Black, 44', 'BK-M82B-44', 'Black', 1898.0944, 3374.99, '44', 20.68, 5, 1, '2008-04-30 00:00:00'),
('Mountain-100 Silver, 38', 'BK-M82S-38', 'Silver', 1898.0944, 3374.99, '38', 20.77, 5, 1, '2008-04-30 00:00:00'),
('Road-150 Red, 62', 'BK-R93R-62', 'Red', 2171.2942, 3578.27, '62', 15.25, 6, 2, '2008-04-30 00:00:00'),
('Road-150 Red, 44', 'BK-R93R-44', 'Red', 2171.2942, 3578.27, '44', 14.13, 6, 2, '2008-04-30 00:00:00'),
('HL Road Frame - Black, 58', 'FR-R92B-58', 'Black', 868.6342, 1431.50, '58', 2.24, 2, 3, '2008-04-30 00:00:00'),
('HL Road Frame - Red, 58', 'FR-R92R-58', 'Red', 868.6342, 1431.50, '58', 2.24, 2, 3, '2008-04-30 00:00:00'),
('Sport-100 Helmet, Red', 'HL-U509-R', 'Red', 13.0863, 34.99, NULL, NULL, 11, 6, '2008-04-30 00:00:00'),
('Sport-100 Helmet, Blue', 'HL-U509-B', 'Blue', 13.0863, 34.99, NULL, NULL, 11, 6, '2008-04-30 00:00:00'),
('Mountain Bike Socks, M', 'SO-B909-M', 'White', 3.3963, 9.50, 'M', NULL, 3, NULL, '2008-04-30 00:00:00'),
('Racing Socks, M', 'SO-R809-M', 'White', 4.2677, 8.99, 'M', NULL, 3, NULL, '2008-04-30 00:00:00'),
('Long-Sleeve Logo Jersey, S', 'LJ-0192-S', 'Multi', 38.4923, 49.99, 'S', NULL, 9, 5, '2008-04-30 00:00:00'),
('Long-Sleeve Logo Jersey, M', 'LJ-0192-M', 'Multi', 38.4923, 49.99, 'M', NULL, 9, 5, '2008-04-30 00:00:00'),
('Long-Sleeve Logo Jersey, L', 'LJ-0192-L', 'Multi', 38.4923, 49.99, 'L', NULL, 9, 5, '2008-04-30 00:00:00'),
('AWC Logo Cap', 'CA-1098', 'Multi', 6.9223, 8.99, NULL, NULL, 4, NULL, '2008-04-30 00:00:00');