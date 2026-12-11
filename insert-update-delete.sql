USE northwind;

DESCRIBE Suppliers;

DESCRIBE Products;

-- 1. Add a new supplier
INSERT INTO Suppliers (CompanyName, ContactName, City, Country)
VALUES ('Tea Company', 'Dana', 'Bishkek', 'Kyrgyzstan');

SELECT *
FROM Suppliers
WHERE CompanyName = 'Tea Company';


-- 2. Add a new product provided by that supplier
INSERT INTO Products (ProductName, SupplierID, UnitPrice)
VALUES ('Green Tea', 30, 20.00);

SELECT *
FROM Products
WHERE SupplierID = 30;

-- 3. List all products and their suppliers
SELECT Products.ProductName,
       Suppliers.CompanyName
FROM Products
         JOIN Suppliers
              ON Products.SupplierID = Suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%
UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;

SELECT ProductName, UnitPrice
FROM Products
WHERE ProductID = 78;

-- 5. List the products and prices of all products from that supplier
SELECT ProductName, UnitPrice
FROM Products
WHERE SupplierID = 30;

-- 6. Delete the new product
DELETE FROM Products
WHERE ProductID = 78;

SELECT *
FROM Products
WHERE ProductID = 78;

-- 7. Delete the new supplier
DELETE FROM Suppliers
WHERE SupplierID = 30;

SELECT *
FROM Suppliers
WHERE SupplierID = 30;

-- 8. List all products
SELECT *
FROM Products;

-- 9. List all suppliers
SELECT *
FROM Suppliers;