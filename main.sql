CREATE TABLE Customers (
  CustomerID int,
  CustomerName varchar(255),
  ContactName varchar(255),
  Country varchar(255)
);

CREATE TABLE Orders (
  OrderID int,
  CustomerID int,
  OrderDate datetime
);

CREATE TABLE Products (
  ProductID int,
  ProductName varchar(255),
  SupplierID int
);

CREATE TABLE OrderDetails (
  OrderID int,
  ProductID int,
  UnitPrice decimal(10, 2)
);

INSERT INTO Customers (CustomerID, CustomerName, ContactName, Country)
VALUES
(1, 'John Doe', 'John Doe', 'USA'),
(2, 'Jane Doe', 'Jane Doe', 'Canada'),
(3, 'Bob Smith', 'Bob Smith', 'UK');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES
(1, 1, '2022-01-01'),
(2, 1, '2022-01-15'),
(3, 2, '2022-02-01');

INSERT INTO Products (ProductID, ProductName, SupplierID)
VALUES
(1, 'Product A', 1),
(2, 'Product B', 2),
(3, 'Product C', 3);

INSERT INTO OrderDetails (OrderID, ProductID, UnitPrice)
VALUES
(1, 1, 10.99),
(1, 2, 5.99),
(2, 3, 7.99),
(3, 1, 12.99);

INSERT INTO Customers (CustomerID, CustomerName, ContactName, Country)
SELECT o.CustomerID, c.CustomerName, c.ContactName, c.Country
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE o.OrderID NOT IN (SELECT OrderID FROM OrderDetails);

INSERT INTO OrderDetails (OrderID, ProductID, UnitPrice)
SELECT o.OrderID, p.ProductID, p.UnitPrice
FROM Orders o
JOIN Products p ON o.OrderID = p.ProductID
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.OrderID NOT IN (SELECT OrderID FROM OrderDetails);

CREATE TABLE CustomerOrders (
  CustomerID int,
  OrderID int,
  OrderDate datetime
);

INSERT INTO CustomerOrders (CustomerID, OrderID, OrderDate)
SELECT c.CustomerID, o.OrderID, o.OrderDate
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

CREATE TABLE ProductOrders (
  ProductID int,
  OrderID int,
  UnitPrice decimal(10, 2)
);

INSERT INTO ProductOrders (ProductID, OrderID, UnitPrice)
SELECT p.ProductID, o.OrderID, od.UnitPrice
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID;

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;
SELECT * FROM CustomerOrders;
SELECT * FROM ProductOrders;