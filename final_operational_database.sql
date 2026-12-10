--The codes below will drop all six tables.
/*
DROP TABLE OrderDetail;
DROP TABLE Order1;
DROP TABLE Staff;
DROP TABLE Customer;
DROP TABLE Product;
DROP TABLE Vendor;
*/

--Table for vendor information
CREATE TABLE Vendor (
	VendorID		INT			PRIMARY KEY NOT NULL,
	Phone	        	VARCHAR2(12)        NOT NULL,
	StreetAddress		VARCHAR2(30),
    City	        	VARCHAR2(30),
    State		        VARCHAR2(30),
    ZipCode	        	VARCHAR2(10)        NOT NULL
    );

--Table for product information  
CREATE TABLE Product (
	ProductID		INT			PRIMARY KEY NOT NULL,
	VendorID	    INT                     NOT NULL,
	ProductName		VARCHAR2(30)
);

--Table for customer information
CREATE TABLE Customer (
	CustomerID		    INT			PRIMARY KEY NOT NULL,
	FirstName	        VARCHAR2(30)            NOT NULL,
	LastName	        VARCHAR2(30)            NOT NULL,
    Email		        VARCHAR2(30)            NOT NULL,
    StreetAddress		VARCHAR2(30)            NOT NULL,
    City	        	VARCHAR2(30)            NOT NULL,
    State		        VARCHAR2(30)            NOT NULL,
    ZipCode	            VARCHAR2(10)            NOT NULL             
    );


--Table for staff information
CREATE TABLE Staff (
	StaffID		    INT			PRIMARY KEY NOT NULL,
	FirstName	        VARCHAR2(30)            NOT NULL,
	LastName	        VARCHAR2(30)            NOT NULL,
    Email		        VARCHAR2(30)            NOT NULL,
    StreetAddress		VARCHAR2(30)            NOT NULL,
    City	        	VARCHAR2(30)            NOT NULL,
    State		        VARCHAR2(30)            NOT NULL,
    ZipCode	            VARCHAR2(10)            NOT NULL             
    );
    
--Table for order information.
CREATE TABLE Order1 (
	OrderID		        INT			PRIMARY KEY NOT NULL,
	CustomerID	        INT                     NOT NULL,
	StaffID		        INT                     NOT NULL,
    ShippingMethod		        VARCHAR2(20),
    OrderStatus	        	    VARCHAR2(20),
    Price	                    NUMBER(6,2),
    QuantityOrdered     INT
    );
 
 --Associative table containing information about product and orders.    
CREATE TABLE OrderDetail (
	OrderDetailID		INT			PRIMARY KEY NOT NULL,
	ProductID	        INT                     NOT NULL,
	OrderID		        INT                     NOT NULL
    );

--The ALTER TABLE statements below add the foreign keys.
ALTER TABLE Product 
ADD CONSTRAINT FK_VendorID FOREIGN KEY (VendorID) REFERENCES Vendor(VendorID);

ALTER TABLE OrderDetail 
ADD CONSTRAINT FK_ProductID FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
ADD CONSTRAINT FK_OrderID FOREIGN KEY (OrderID) REFERENCES Order1(OrderID);

ALTER TABLE Order1 
ADD CONSTRAINT FK_CustomerID FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
ADD CONSTRAINT FK_StaffID FOREIGN KEY (StaffID) REFERENCES Staff(StaffID);

--Data for Vendor table
INSERT ALL 
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(7, '615-716-9759', '01725 Sugar Circle', 'Nashville', 'Tennessee', '37240')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(5, '916-944-2604', '86749 Northport Circle', 'Sacramento', 'California', '94250')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(39, '443-109-4565', '58 Roxbury Road', 'Annapolis', 'Maryland', '21405')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(27, '713-358-0690', '389 Toban Center', 'Houston', 'Texas', '77045')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(100, '865-953-4457', '67712 Hansons Hill', 'Amarillo', 'Texas', '79165')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(84, '559-148-3723', '171 Corscot Terrace', 'Fresno', 'California', '93715')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(31, '828-581-4079', '49629 Ronald Regan Junction', 'Asheville', 'North Carolina', '28805')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(3, '212-761-0218', '13084 Eastwood Street', 'Brooklyn', 'New York', '11247')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(58, '850-281-6138', '40 Vahlen Junction', 'Pensacola', 'Florida', '32505')
INTO Vendor
	(VendorID, Phone, StreetAddress, City, State, ZipCode)
VALUES  
	(79, '515-738-5534', '98 Grasskamp Plaza', 'Des Moines', 'Iowa', '50393')
SELECT 1 FROM dual;

--Data for Product table.
INSERT ALL 
INTO Product
	(ProductID, VendorID, ProductName)
VALUES  
	(20, 7, 'Lamb - Bones')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(75, 5, 'Gatorade - Orange')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(42, 39, 'Sorrel - Fresh')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(74, 27, 'Pepper - Black, Crushed')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(44, 100, 'Jicama')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(41, 84, 'Butter - Salted')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(26, 31, 'Marzipan 50/50')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(100, 3, 'Bar Mix - Lime')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES  
	(59, 79, 'Potato - Sweet')
INTO Product 
	(ProductID, VendorID, ProductName)
VALUES 
	(21, 79, 'Pickerel - Fillets')
SELECT 1 FROM dual;

--Data for Customer table.
INSERT ALL 
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(12, 'Sonnie', 'Ziehms', 'sziehms1t@free.fr', '251 Pawling Circle', 'Omaha', 'Nebraska', '68110')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(44, 'Randy', 'Burker',	'rburker0@paginegialle.it',	'3822 Express Court', 'Pittsburgh',	'Pennsylvania', '15220')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(78, 'Mamie', 'Woller', 'mwollerp@yelp.com', '20 Ludington Way', 'Odessa', 'Texas', '79764')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(18, 'Anselma',	'Elford', 'aelford0@ft.com', '942 Bashford Alley', 'Dallas', 'Texas', '75236')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(71, 'Hunt', 'Clemerson', 'hclemerson1m@163.com', '25 Chive Hill',	'Scranton',	'Pennsylvania', '18505')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(57, 'Jeane', 'Hachette', 'jhachette1x@blogtalkradio.com', '5108 Oakridge Trail', 'Valdosta', 'Georgia', '31605')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(70, 'Si', 'Imesen', 'simesen2q@hugedomains.com', '1 Schurz Drive',	'Long Beach', 'California', '90805')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(1, 'Felipa', 'Ballintime',	'fballintimev@intel.com', '90 Amoth Parkway', 'Cleveland', 'Ohio', '44105')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(41, 'Cordell',	'Rooze', 'crooze17@reddit.com',	'3758 Sunfield Center',	'Phoenix', 'Arizona', '85030')
INTO Customer
	(CustomerID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(42, 'Vance', 'Mc Carrick',	'vmccarrick18@vinaora.com',	'9969 Oak Valley Avenue', 'San Francisco', 'California', '94154')
SELECT 1 FROM dual;

--Data for Staff table.  
INSERT ALL 
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(57, 'Ancell', 'Straneo', 'astraneom@hhs.gov',	'4 Nobel Place', 'Saint Paul', 'Minnesota', '55103')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(22, 'Loy',	'Lepope', 'llepope2d@deviantart.com', '7 Summerview Terrace', 'Jefferson City',	'Missouri', '65110')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(27, 'Joycelin', 'Tureville', 'jtureville2h@amazon.de', '373 Dayton Junction', 'Colorado Springs', 'Colorado', '80905')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(7, 'Goddart', 'Gaiford', 'ggaiford1@printfriendly.com', '32373 Merry Court', 'Madison', 'Wisconsin', '53710')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(93, 'Misha', 'Biskupiak', 'mbiskupiak12@meetup.com', '49 Center Circle', 'Alhambra', 'California', '91841')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(59, 'Ennis', 'Sowten', 'esowten1f@unblog.fr',	'219 Porter Drive',	'Vienna', 'Virginia', '22184')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(49, 'Valle', 'Klishin', 'vklishinh@businessinsider.com', '08 Briar Crest Hill', 'Richmond', 'Virginia', '23272')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(48, 'Hadley', 'Silverthorn', 'hsilverthorn23@cnn.com',	'2 Macpherson Point', 'Milwaukee', 'Wisconsin', '53225')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(72, 'Job',	'Coleborn',	'jcoleborn2l@webnode.com', '45 Loftsgordon Alley', 'Billings', 'Montana', '59112')
INTO Staff
	(StaffID, FirstName, LastName, Email, StreetAddress, City, State, ZipCode)
VALUES
(31, 'Dela', 'Mewitt', 'dmewitt1k@slate.com', '93 Packers Point', 'Charlotte', 'North Carolina', '28263')
SELECT 1 FROM dual;

--Data for Order1 table.
INSERT ALL 
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(68, 12, 57, 'Shipping', 'Not Processed', 39.99, 61)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(53, 44, 22, 'Shipping', 'Delivered', 39.99, 60)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(41, 78, 27, 'Pickup', 'Ready for Pickup', 39.99, 21)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(2,	18,	7, 'Pickup', 'Ready for Pickup', 59.99,	14)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(44, 71, 93, 'Shipping', 'Shipped', 39.99, 82)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(15, 57, 59, 'Shipping', 'Not Processed', 39.99, 67)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(43, 70, 49	, 'Shipping', 'Delivered', 59.99, 14)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(4,	1, 48, 'Shipping', 'Shipped', 59.99, 42)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(58, 41, 72	, 'Shipping', 'Delivered', 49.99, 34)
INTO Order1
	(OrderID, CustomerID, StaffID, ShippingMethod, OrderStatus, Price, QuantityOrdered)
VALUES
(76, 42, 31	, 'Pickup', 'Ready for Pickup', 29.99, 56)
SELECT 1 FROM dual;

--Data for OrderDetail table.
INSERT ALL 
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(52, 20, 68)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(67, 75, 53)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(12, 42, 41)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(82, 74, 2)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(21, 44, 44)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(13, 41, 15)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(5, 26, 43)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(53, 100, 4)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(35, 59, 58)
INTO OrderDetail
	(OrderDetailID, ProductID, OrderID)
VALUES
(10, 21, 76)
SELECT 1 FROM dual;

COMMIT;


--Union. This query combines the products supplied by vendors in Texas with the products supplied by vendors in California.
--This will be useful to the company because it lists the contact information of the vendors in those two states.
--They can use the phone numbers from this query to contact the vendors when the company has low supplies of products.
CREATE OR REPLACE PROCEDURE GetVendorbyProduct_sp

AS GVP SYS_REFCURSOR; 


/*-------------------------------------------------------------------------------------------------
CREATED: April 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used to find products from Texas and California vendors, with each vendor's phone number.

 Example: EXEC GetVendorbyProduct_sp;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 04/08/2023		ADMIN		Procedure Created 
----------------------------------------------------------------------------------------------------*/

BEGIN

OPEN GVP FOR

    SELECT P.ProductID, V.VendorID, P.ProductName, V.Phone
    FROM Vendor V
    INNER JOIN Product P
    ON V.VendorID = P.VendorID
    WHERE V.State = 'Texas'

    UNION

    SELECT P.ProductID, V.VendorID, P.ProductName, V.Phone
    FROM Vendor V
    INNER JOIN Product P
    ON V.VendorID = P.VendorID
    WHERE V.State = 'California';
    
DBMS_SQL.RETURN_RESULT(GVP);    
    
END;


/



--Subquery. This query shows the orders that have not been processed yet and the staff member assigned to each one.
--It is helpful because the company can quickly see which staff member is responsible for an order that is still waiting,
--and follow up with them about it.
CREATE OR REPLACE PROCEDURE GetStaffbyOrder_sp

AS GSO SYS_REFCURSOR; 


/*-------------------------------------------------------------------------------------------------
CREATED: April 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used to find unprocessed orders and the staff assigned to them.

 Example: EXEC GetStaffbyOrder_sp;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 04/08/2023		ADMIN		Procedure Created 
----------------------------------------------------------------------------------------------------*/

BEGIN

OPEN GSO FOR

    SELECT O.OrderID, S.StaffID, OrderStatus
    FROM Staff S
    INNER JOIN Order1 O 
    ON S.StaffID = O.StaffID
    WHERE OrderStatus IN
                (SELECT O.OrderStatus
                FROM Order1 O
                Where O.OrderStatus = 'Not Processed');
    
DBMS_SQL.RETURN_RESULT(GSO);    
    
END;


/



--Stored Procedure using parameters. This procedure takes a customer's first and last name
--and returns the customer's ID along with the order IDs that belong to them.
--This is useful because it lets staff look up which orders a customer placed.
CREATE OR REPLACE PROCEDURE GetCustomerIDbyOrderID_sp
(
CustomerFirstName IN VARCHAR2,
CustomerLastName IN VARCHAR2
)
AS GCO SYS_REFCURSOR;
/*-------------------------------------------------------------------------------------------------
CREATED: April 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used to find the orders placed by a customer, given the customer's first and last name.

 Example: EXEC GetCustomerIDbyOrderID_sp('Sonnie', 'Ziehms');

 CHANGE HISTORY
 Date			Modified By		Notes
 04/08/2023		ADMIN		Procedure Created 
----------------------------------------------------------------------------------------------------*/

BEGIN

OPEN GCO FOR

    SELECT C.CustomerID, C.FirstName, C.LastName, O.OrderID
    FROM Customer C
    INNER JOIN Order1 O
	ON C.CustomerID = O.CustomerID
    WHERE C.FirstName = CustomerFirstName
    AND C.LastName = CustomerLastName;
    
DBMS_SQL.RETURN_RESULT(GCO);    
    
END;


/



--Transaction query. This procedure inserts a new vendor into the Vendor table.
--It is useful when the company starts a partnership with a new vendor and needs to
--store that vendor's contact information.
CREATE OR REPLACE PROCEDURE AddVendor_sp (
    p_VendorID      IN Vendor.VendorID%TYPE,
    p_Phone         IN Vendor.Phone%TYPE,
    p_StreetAddress IN Vendor.StreetAddress%TYPE,
    p_City          IN Vendor.City%TYPE,
    p_State         IN Vendor.State%TYPE,
    p_ZipCode       IN Vendor.ZipCode%TYPE
)
AS

/*-------------------------------------------------------------------------------------------------
CREATED: April 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Inserts a new vendor into the Vendor table.

 Example: EXEC AddVendor_sp(91, '407-583-8006', '9 Sugar Parkway', 'Orlando', 'Florida', '32885');

 CHANGE HISTORY
 Date			Modified By		Notes
 04/08/2023		ADMIN		Procedure Created
----------------------------------------------------------------------------------------------------*/

BEGIN

    INSERT INTO Vendor
        (VendorID, Phone, StreetAddress, City, State, ZipCode)
    VALUES
        (p_VendorID, p_Phone, p_StreetAddress, p_City, p_State, p_ZipCode);

    COMMIT;

END;
/


--Aggregate and Having Clause - This query counts the orders placed in each state and shows states with more than one order.
--It helps staff see which states generate repeat business.
CREATE OR REPLACE PROCEDURE ProcessCustomerOrder_sp

AS PCO SYS_REFCURSOR; 


/*-------------------------------------------------------------------------------------------------
CREATED: May 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Counts orders per state and returns states with more than one order.

 Example: EXEC ProcessCustomerOrder_sp;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 05/08/2023		ADMIN		Procedure Created 
----------------------------------------------------------------------------------------------------*/

BEGIN

OPEN PCO FOR

SELECT C.State,
       COUNT(O.OrderID) AS OrderCount
FROM Customer C
INNER JOIN Order1 O
ON C.CustomerID = O.CustomerID
GROUP BY C.State
HAVING COUNT(O.OrderID) > 1
ORDER BY OrderCount DESC, C.State;

DBMS_SQL.RETURN_RESULT(PCO);    
    
END;


/




--Case Statement - This query checks whether each order's price meets the price goal of 30.
CREATE OR REPLACE PROCEDURE MeetSalesGoal_sp

AS MSG SYS_REFCURSOR; 


/*-------------------------------------------------------------------------------------------------
CREATED: May 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used to check if each order is GOAL MET or Not Met based on a price target of 30.

 Example: EXEC MeetSalesGoal_sp;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 05/08/2023		ADMIN		Procedure Created 
----------------------------------------------------------------------------------------------------*/

BEGIN

OPEN MSG FOR

Select Price, Case 
        WHEN Price >= 30 THEN 'GOAL MET'
        ELSE 'Not Met'
        END AS is_a_goal  
FROM Order1;
    
DBMS_SQL.RETURN_RESULT(MSG);    
    
END;

/



--Where Clause - This query finds customers who placed an order and live in Nebraska.
--It helps when trying to find which customers in a specific state have purchased from the store.
CREATE OR REPLACE PROCEDURE CustomerOrderState_sp

AS COS SYS_REFCURSOR; 


/*-------------------------------------------------------------------------------------------------
CREATED: May 8, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used to find customers who have placed orders and live in Nebraska.

 Example: EXEC CustomerOrderState_sp;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 05/08/2023		ADMIN		Procedure Created 
----------------------------------------------------------------------------------------------------*/

BEGIN

OPEN COS FOR

SELECT Distinct C.CustomerID, OrderID, C.State
From Customer C
INNER JOIN Order1 O
ON C.CustomerID = O.CustomerID
Where State = 'Nebraska';
    
DBMS_SQL.RETURN_RESULT(COS);    
    
END;

/



--First View - Used by client to list the orders that are ready for pickup and the staff assigned to them.
CREATE OR REPLACE VIEW OrderStatusReport_vw

AS

/*-------------------------------------------------------------------------------------------------
CREATED: May 5, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used by client to list the orders that are ready for pickup and the staff assigned to them.

 Example: SELECT  OrderID, StaffID, OrderStatus
		  FROM    OrderStatusReport_vw;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 05/05/2023		ADMIN		View Created 
----------------------------------------------------------------------------------------------------*/

SELECT O.OrderID, S.StaffID, OrderStatus
FROM Staff S
INNER JOIN Order1 O 
ON S.StaffID = O.StaffID
WHERE OrderStatus = 'Ready for Pickup';


--To see the view

SELECT  OrderID, StaffID, OrderStatus
		  FROM    OrderStatusReport_vw;
          
          

--Second View - Used by client to list the orders customers chose to pick up and the staff assigned to them.
CREATE OR REPLACE VIEW ShippingMethod_vw

AS

/*-------------------------------------------------------------------------------------------------
CREATED: May 5, 2023
AUTHOR:  Mustafa Al Hamowandi
DESCRIPTION: Used by client to list the orders customers chose to pick up and the staff assigned to them.

 Example: SELECT  OrderID, StaffID, ShippingMethod
		  FROM    ShippingMethod_vw;
	
 CHANGE HISTORY
 Date			Modified By		Notes
 05/05/2023		ADMIN		View Created 
----------------------------------------------------------------------------------------------------*/

SELECT O.OrderID, S.StaffID, ShippingMethod
FROM Staff S
INNER JOIN Order1 O 
ON S.StaffID = O.StaffID
WHERE ShippingMethod = 'Pickup';


--To see the view

SELECT  OrderID, StaffID, ShippingMethod
FROM    ShippingMethod_vw;

Select CustomerID, FirstName, LastName, State, zipcode
From Customer;