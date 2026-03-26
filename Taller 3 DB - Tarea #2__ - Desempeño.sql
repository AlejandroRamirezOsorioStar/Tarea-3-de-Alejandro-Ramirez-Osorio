USE Northwind

-- 1. ¿Cuáles son todos los productos disponibles en la tienda?

SELECT * FROM Products;

-- 2. ¿Cuál es el nombre y el teléfono de cada empresa transportista?

SELECT CompanyName, Phone FROM Shippers;

-- 3. ¿Cuáles son los nombres y ciudades de todos los clientes?

SELECT CompanyName, City FROM customers;

-- 4. ¿Qué productos tienen un precio unitario mayor a $50?

SELECT ProductName, UnitPrice FROM Products WHERE UnitPrice > 50;

-- 5. ¿Qué clientes son de la ciudad de 'London'?

SELECT CompanyName, City FROM Customers WHERE City = 'London';

-- 6. ¿Qué pedidos fueron enviados a 'France'?

SELECT OrderID, CustomerID, ShipCountry FROM Orders WHERE ShipCountry = 'France';

-- 7. ¿Qué productos cuestan más de $20 Y tienen más de 20 unidades en stock?

SELECT ProductName, UnitPrice, UnitsInStock 
FROM Products 
WHERE UnitPrice > 20 AND UnitsInStock > 20;

-- 8. ¿Qué clientes son de 'Mexico' O de 'Argentina'?

SELECT CompanyName, Country 
FROM Customers 
WHERE Country = 'Mexico' OR Country = 'Argentina';

-- 9. ¿Qué productos NO pertenecen a la categoría con CategoryID = 1?

SELECT ProductName, CategoryID 
FROM Products 
WHERE CategoryID != 1;   -- o también: WHERE NOT CategoryID = 1

-- 10 ¿Qué empleados nacieron después de 1960 Y son del territorio de ventas activo? 
-- (Nota: "territorio de ventas activo" suele interpretarse como empleados que tienen territorios asignados. 
-- Usamos BirthDate y la tabla EmployeeTerritories).

SELECT FirstName, LastName, BirthDate 
FROM Employees 
WHERE BirthDate > '1960-01-01' 
AND EmployeeID IN (SELECT EmployeeID FROM EmployeeTerritories);

-- 11. ¿Cuáles son todos los productos ordenados de mayor a menor precio?

SELECT ProductName, UnitPrice 
FROM Products 
ORDER BY UnitPrice DESC;

-- 12. ¿Cómo se listan los clientes ordenados alfabéticamente por país?

SELECT CompanyName, Country 
FROM Customers 
ORDER BY Country;

-- 13. ¿Cuáles son los proveedores ordenados por país y luego por nombre de empresa?

SELECT CompanyName, Country 
FROM Suppliers 
ORDER BY Country, CompanyName;

-- 14. Agrega una nueva empresa transportista llamada 'Rápido Colombia' con teléfono '604-555-0199'.

INSERT INTO Shippers (CompanyName, Phone) 
VALUES ('Rápido Colombia', '604-555-0199');

-- 15. Registra un nuevo proveedor con el nombre de tu empresa, ubicado en Medellín, Colombia.
-- (Ejemplo: supongamos que tu empresa se llama "Mi Empresa SAS")

INSERT INTO Suppliers (CompanyName, City, Country) 
VALUES ('Mi Empresa SAS', 'Medellín', 'Colombia');

-- 16. Inserta un nuevo cliente con CustomerName='SENA Envigado', ContactName='Instructor SQL', City='Envigado', Country='Colombia'.

INSERT INTO Customers (CompanyName, ContactName, City, Country) 
VALUES ('SENA Envigado', 'Instructor SQL', 'Envigado', 'Colombia');

-- 17. ¿Qué pedidos aún no tienen fecha de envío registrada?

SELECT OrderID, OrderDate, ShippedDate 
FROM Orders 
WHERE ShippedDate IS NULL;

-- 18. ¿Qué empleados no tienen región asignada?

SELECT FirstName, LastName, Region 
FROM Employees 
WHERE Region IS NULL;

-- 19. ¿Qué pedidos SÍ tienen fecha de envío registrada (no es NULL)?

SELECT OrderID, OrderDate, ShippedDate 
FROM Orders 
WHERE ShippedDate IS NOT NULL;

-- 20. Cambia el teléfono del transportista 'Rápido Colombia' que insertaste al número '601-555-0200'.

UPDATE Shippers 
SET Phone = '601-555-0200' 
WHERE CompanyName = 'Rápido Colombia';

-- 21. Actualiza el país del proveedor con SupplierID = 1 a 'Canada'.

UPDATE Suppliers 
SET Country = 'Canada' 
WHERE SupplierID = 1;

-- 22. Aumenta en $5 el precio de todos los productos que cuesten menos de $10.

UPDATE Products 
SET UnitPrice = UnitPrice + 5 
WHERE UnitPrice < 10;

-- 23. Elimina el transportista 'Rápido Colombia' que insertaste anteriormente.

DELETE FROM Shippers 
WHERE CompanyName = 'Rápido Colombia';

-- 24. Elimina el cliente con CustomerName='SENA Envigado' que registraste antes.

DELETE FROM Customers 
WHERE CompanyName = 'SENA Envigado';

-- 25. ¿Cuáles son los primeros 5 productos registrados en la base de datos?
-- (Ordenados por ProductID, que suele ser el orden de registro)

SELECT * FROM Products 
ORDER BY ProductID 
LIMIT 5;

-- 26. ¿Cuáles son los 3 pedidos más recientes?

SELECT * FROM Orders 
ORDER BY OrderDate DESC 
LIMIT 3;

-- 27.  ¿Cuáles son los 10 clientes registrados primero en el sistema?

SELECT * FROM Customers 
ORDER BY CustomerID 
LIMIT 10;

-- 28.  ¿Cuál es el precio más barato y el más caro entre todos los productos?

SELECT MIN(UnitPrice) AS PrecioMasBarato, MAX(UnitPrice) AS PrecioMasCaro 
FROM products;

-- 29. ¿Cuál es la fecha del pedido más antiguo y del más reciente?

SELECT MIN(OrderDate) AS PedidoMasAntiguo, MAX(OrderDate) AS PedidoMasReciente 
FROM Orders;

-- 30. ¿Cuál es el mayor y el menor valor de flete (Freight) en todos los pedidos?

SELECT MIN(Freight) AS FleteMinimo, MAX(Freight) AS FleteMaximo 
FROM Orders;

-- 31. ¿Cuántos clientes hay registrados en total?

SELECT COUNT(*) AS TotalClientes FROM Customers;

-- 32. ¿Cuál es el precio promedio de todos los productos?

SELECT AVG(UnitPrice) AS PrecioPromedio FROM Products;

-- 33. ¿Cuánto suman todos los fletes (Freight) de todos los pedidos?

SELECT SUM(Freight) AS SumaTotalFletes FROM Orders;

-- 34. ¿Cuántos productos hay por cada categoría?

SELECT CategoryID, COUNT(*) AS CantidadProductos 
FROM Products 
GROUP BY CategoryID;

-- 35. ¿Qué productos tienen un nombre que empieza por la letra 'C'?

SELECT ProductName FROM Products WHERE ProductName LIKE 'C%';

-- 36. ¿Qué clientes tienen un nombre de contacto que termina en 'a'?

SELECT ContactName FROM Customers WHERE ContactName LIKE '%a';

-- 37. ¿Qué proveedores tienen la palabra 'food' en algún lugar de su nombre de empresa?

SELECT CompanyName FROM Suppliers WHERE CompanyName LIKE '%food%';

-- 38. ¿Qué productos tienen exactamente 4 letras en su nombre?

SELECT ProductName FROM Products WHERE ProductName LIKE '____';

-- 39. ¿Qué clientes son de 'France', 'Germany' o 'Spain'?

SELECT CompanyName, Country 
FROM Customers 
WHERE Country IN ('France', 'Germany', 'Spain');

-- 40. ¿Qué pedidos fueron realizados entre el 1 de enero de 1997 y el 31 de diciembre de 1997?

SELECT OrderID, OrderDate 
FROM Orders 
WHERE OrderDate BETWEEN '1997-01-01' AND '1997-12-31';