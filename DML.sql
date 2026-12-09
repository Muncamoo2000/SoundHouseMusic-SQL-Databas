
USE SoundHouseMusic;
GO

/* DML 1: Delete an entire order using its unique OrderID.
   Child records must be deleted before the parent order. */

DECLARE @OrderID INT = 20;

BEGIN TRANSACTION;

DELETE FROM Payments
WHERE OrderID = @OrderID;

DELETE FROM OrderDetails
WHERE OrderID = @OrderID;

DELETE FROM Orders
WHERE OrderID = @OrderID;

COMMIT TRANSACTION;
GO


/* DML 2: Update a product's price using its unique ProductID. */

UPDATE Products
SET Price = 829.99
WHERE ProductID = 1;
GO


/* DML 3: Update inventory quantity for a specific product. */

UPDATE Inventory
SET QuantityAvailable = 10
WHERE ProductID = 1;
GO


/* DML 4: Update an order's sales channel. */

UPDATE Orders
SET SalesChannel = 'Online'
WHERE OrderID = 1;
GO


/* DML 5: Update an employee's job title. */

UPDATE Employees
SET JobTitle = 'Senior Sales Associate'
WHERE EmployeeID = 2;
GO
