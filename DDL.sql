
USE SoundHouseMusic;
GO

-- 1. Customers
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20)
);

-- 2. Employees
CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    JobTitle VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL
);

-- 3. Products
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    SKU VARCHAR(30) NOT NULL UNIQUE,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Description VARCHAR(255),
    ProductType VARCHAR(10) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    CONSTRAINT CK_ProductType
        CHECK (ProductType IN ('New', 'Used')),
    CONSTRAINT CK_ProductPrice CHECK (Price >= 0)
);

-- 4. Inventory
CREATE TABLE Inventory (
    InventoryID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    QuantityAvailable INT NOT NULL,
    ConditionNotes VARCHAR(255),
    SerialNumber VARCHAR(50),
    CONSTRAINT FK_Inventory_Products
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    CONSTRAINT CK_InventoryQuantity CHECK (QuantityAvailable >= 0)
);

-- 5. Orders
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    EmployeeID INT,
    OrderDate DATE NOT NULL,
    OrderStatus VARCHAR(30) NOT NULL,
    SalesChannel VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    CONSTRAINT FK_Orders_Employees
        FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- 6. Order Details
CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SalePrice DECIMAL(10,2) NOT NULL,
    DiscountAmount DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Products
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    CONSTRAINT CK_OrderDetailsQuantity CHECK (Quantity > 0),
    CONSTRAINT CK_OrderDetailsPrice CHECK (SalePrice >= 0)
);

-- 7. Payments
CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentMethod VARCHAR(30) NOT NULL,
    PaymentStatus VARCHAR(30) NOT NULL,
    TransactionReference VARCHAR(100),
    Amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Payments_Orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT CK_PaymentAmount CHECK (Amount >= 0)
);
GO

USE SoundHouseMusic;
GO

-- 1. CUSTOMERS: 20 records
INSERT INTO Customers (FirstName, LastName, Email, Phone)
VALUES
('James','Carter','jcarter@email.com','847-555-0101'),
('Emily','Brooks','ebrooks@email.com','847-555-0102'),
('Michael','Reed','mreed@email.com','847-555-0103'),
('Sarah','Morgan','smorgan@email.com','847-555-0104'),
('Daniel','Foster','dfoster@email.com','847-555-0105'),
('Olivia','Hayes','ohayes@email.com','847-555-0106'),
('David','Bennett','dbennett@email.com','847-555-0107'),
('Sophia','Ward','sward@email.com','847-555-0108'),
('Matthew','Price','mprice@email.com','847-555-0109'),
('Ava','Kelly','akelly@email.com','847-555-0110'),
('Christopher','Ross','cross@email.com','847-555-0111'),
('Mia','Cooper','mcooper@email.com','847-555-0112'),
('Andrew','Bailey','abailey@email.com','847-555-0113'),
('Isabella','Rivera','irivera@email.com','847-555-0114'),
('Joshua','Wood','jwood@email.com','847-555-0115'),
('Charlotte','Gray','cgray@email.com','847-555-0116'),
('Ryan','James','rjames@email.com','847-555-0117'),
('Amelia','Watson','awatson@email.com','847-555-0118'),
('Brandon','Brooks','bbrooks@email.com','847-555-0119'),
('Grace','Murphy','gmurphy@email.com','847-555-0120');

-- 2. EMPLOYEES: 20 records
INSERT INTO Employees (FirstName, LastName, JobTitle, HireDate)
VALUES
('Alex','Turner','Store Manager','2021-03-15'),
('Jessica','Adams','Sales Associate','2022-06-10'),
('Brian','Collins','Inventory Specialist','2020-09-01'),
('Lauren','Perry','Sales Associate','2023-01-12'),
('Kevin','Long','Department Manager','2019-04-22'),
('Rachel','Patterson','Sales Associate','2022-11-05'),
('Eric','Hughes','Online Sales Coordinator','2021-08-17'),
('Nicole','Flores','Sales Associate','2024-02-19'),
('Justin','Washington','Inventory Specialist','2020-12-01'),
('Hannah','Butler','Customer Service','2023-07-14'),
('Steven','Simmons','Sales Associate','2021-05-03'),
('Megan','Foster','Department Manager','2018-10-29'),
('Tyler','Gonzalez','Sales Associate','2024-04-08'),
('Samantha','Bryant','Customer Service','2022-02-16'),
('Nathan','Alexander','Inventory Specialist','2019-07-11'),
('Kayla','Russell','Sales Associate','2023-09-20'),
('Patrick','Griffin','Online Sales Coordinator','2020-01-06'),
('Brianna','Diaz','Sales Associate','2024-06-03'),
('Adam','Hayes','Department Manager','2017-08-21'),
('Victoria','Myers','Customer Service','2022-12-12');

-- 3. PRODUCTS: 20 records
INSERT INTO Products (SKU, ProductName, Category, Description, ProductType, Price)
VALUES
('GTR-001','Fender Player Stratocaster','Guitars','Electric guitar, three single-coil pickups','New',799.99),
('GTR-002','Gibson Les Paul Studio','Guitars','Solid-body electric guitar','Used',1099.99),
('BAS-001','Ibanez GSR200 Bass','Bass','Four-string electric bass','New',249.99),
('BAS-002','Squier Classic Vibe Bass','Bass','Used four-string bass guitar','Used',299.99),
('KEY-001','Yamaha P-45 Keyboard','Keyboards','Digital piano with weighted keys','New',549.99),
('KEY-002','Roland JUNO-DS61','Keyboards','61-key synthesizer','Used',699.99),
('DRM-001','Pearl Export Drum Set','Drums','Five-piece acoustic drum kit','New',899.99),
('DRM-002','Ludwig Accent Snare','Drums','Used snare drum','Used',149.99),
('AMP-001','Fender Champion 40','Amplifiers','40-watt guitar amplifier','New',229.99),
('AMP-002','Marshall DSL20','Amplifiers','Tube guitar amplifier','Used',499.99),
('MIC-001','Shure SM58 Microphone','Microphones','Dynamic vocal microphone','New',99.99),
('MIC-002','Audio-Technica AT2020','Microphones','Condenser studio microphone','New',119.99),
('REC-001','Focusrite Scarlett 2i2','Recording','USB audio interface','New',179.99),
('REC-002','PreSonus AudioBox','Recording','Two-channel audio interface','Used',89.99),
('ACC-001','DAddario Guitar Strings','Accessories','Electric guitar string set','New',12.99),
('ACC-002','Ernie Ball Guitar Strap','Accessories','Adjustable instrument strap','New',24.99),
('ACC-003','Boss TU-3 Tuner','Accessories','Chromatic pedal tuner','New',99.99),
('ACC-004','Hercules Guitar Stand','Accessories','Folding guitar stand','New',39.99),
('DRM-003','Zildjian 18-inch Crash','Drums','Used crash cymbal','Used',179.99),
('KEY-003','Korg Minilogue','Keyboards','Analog synthesizer','Used',449.99);

-- 4. INVENTORY: 20 records
INSERT INTO Inventory (ProductID, QuantityAvailable, ConditionNotes, SerialNumber)
VALUES
(1,12,'New condition','SN-GTR001'),
(2,2,'Good used condition','SN-GTR002'),
(3,15,'New condition','SN-BAS001'),
(4,3,'Good used condition','SN-BAS002'),
(5,8,'New condition','SN-KEY001'),
(6,2,'Very good used condition','SN-KEY002'),
(7,5,'New condition','SN-DRM001'),
(8,1,'Good used condition','SN-DRM002'),
(9,10,'New condition','SN-AMP001'),
(10,2,'Very good used condition','SN-AMP002'),
(11,25,'New condition','SN-MIC001'),
(12,14,'New condition','SN-MIC002'),
(13,9,'New condition','SN-REC001'),
(14,4,'Good used condition','SN-REC002'),
(15,50,'New condition',NULL),
(16,30,'New condition',NULL),
(17,18,'New condition',NULL),
(18,20,'New condition',NULL),
(19,2,'Good used condition','SN-DRM003'),
(20,1,'Very good used condition','SN-KEY003');

-- 5. ORDERS: 20 records
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate, OrderStatus, SalesChannel)
VALUES
(1,1,'2026-01-12','Completed','In-Store'),
(2,2,'2026-01-25','Completed','Online'),
(3,3,'2026-02-08','Completed','In-Store'),
(4,4,'2026-02-19','Completed','Online'),
(5,5,'2026-03-03','Completed','In-Store'),
(6,6,'2026-03-21','Completed','Online'),
(7,7,'2026-04-05','Completed','In-Store'),
(8,8,'2026-04-17','Completed','Online'),
(9,9,'2026-05-09','Completed','In-Store'),
(10,10,'2026-05-26','Completed','Online'),
(11,11,'2026-06-11','Completed','In-Store'),
(12,12,'2026-06-23','Completed','Online'),
(13,13,'2026-07-07','Completed','In-Store'),
(14,14,'2026-07-19','Completed','Online'),
(15,15,'2026-08-04','Completed','In-Store'),
(16,16,'2026-08-28','Completed','Online'),
(17,17,'2026-09-13','Completed','In-Store'),
(18,18,'2026-09-24','Completed','Online'),
(19,19,'2026-10-10','Completed','In-Store'),
(20,20,'2026-11-02','Completed','Online');

-- 6. ORDER DETAILS: 20 records
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SalePrice, DiscountAmount)
VALUES
(1,1,1,799.99,0),
(2,2,1,1099.99,50),
(3,3,1,249.99,0),
(4,4,1,299.99,0),
(5,5,1,549.99,25),
(6,6,1,699.99,0),
(7,7,1,899.99,50),
(8,8,1,149.99,0),
(9,9,1,229.99,0),
(10,10,1,499.99,25),
(11,11,2,99.99,0),
(12,12,1,119.99,0),
(13,13,1,179.99,0),
(14,14,1,89.99,0),
(15,15,3,12.99,0),
(16,16,2,24.99,0),
(17,17,1,99.99,0),
(18,18,2,39.99,0),
(19,19,1,179.99,0),
(20,20,1,449.99,25);

-- 7. PAYMENTS: 20 records
INSERT INTO Payments (OrderID, PaymentDate, PaymentMethod, PaymentStatus, TransactionReference, Amount)
VALUES
(1,'2026-01-12','Credit Card','Paid','SHM-TXN-001',799.99),
(2,'2026-01-25','Credit Card','Paid','SHM-TXN-002',1049.99),
(3,'2026-02-08','Debit Card','Paid','SHM-TXN-003',249.99),
(4,'2026-02-19','PayPal','Paid','SHM-TXN-004',299.99),
(5,'2026-03-03','Credit Card','Paid','SHM-TXN-005',524.99),
(6,'2026-03-21','Debit Card','Paid','SHM-TXN-006',699.99),
(7,'2026-04-05','Credit Card','Paid','SHM-TXN-007',849.99),
(8,'2026-04-17','PayPal','Paid','SHM-TXN-008',149.99),
(9,'2026-05-09','Credit Card','Paid','SHM-TXN-009',229.99),
(10,'2026-05-26','Debit Card','Paid','SHM-TXN-010',474.99),
(11,'2026-06-11','Credit Card','Paid','SHM-TXN-011',199.98),
(12,'2026-06-23','PayPal','Paid','SHM-TXN-012',119.99),
(13,'2026-07-07','Credit Card','Paid','SHM-TXN-013',179.99),
(14,'2026-07-19','Debit Card','Paid','SHM-TXN-014',89.99),
(15,'2026-08-04','Credit Card','Paid','SHM-TXN-015',38.97),
(16,'2026-08-28','PayPal','Paid','SHM-TXN-016',49.98),
(17,'2026-09-13','Credit Card','Paid','SHM-TXN-017',99.99),
(18,'2026-09-24','Debit Card','Paid','SHM-TXN-018',79.98),
(19,'2026-10-10','Credit Card','Paid','SHM-TXN-019',179.99),
(20,'2026-11-02','PayPal','Paid','SHM-TXN-020',424.99);
GO

-- Verify: each table should contain 20 records
SELECT 'Customers' AS TableName, COUNT(*) AS RecordCount FROM Customers
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Inventory', COUNT(*) FROM Inventory
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrderDetails', COUNT(*) FROM OrderDetails
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments;
