
------ Assignment Day 5------
-------------------------------

---- Create database name INVENTORY

------------------------------------

CREATE DATABASE INVENTORY;

USE INVENTORY;


---- Create different table on Inventory DB

--------------------------------------------

---Supplier Table

CREATE TABLE SUPPLIER
(SID CHAR(5),
 SNAME VARCHAR(20) NOT NULL,
 SADD VARCHAR(40) NOT NULL,
 SCITY VARCHAR(20),
 SPHONE VARCHAR(15),
 EMAIL VARCHAR(30));

---- Product Table
CREATE TABLE PRODUCT
(PID CHAR(5),
 PDESC VARCHAR(50) NOT NULL,
 PRICE INTEGER,
 CATEGORY VARCHAR(25),
 SID CHAR(5));

 --- Stock Table
 CREATE TABLE STOCK
(PID CHAR(5),
 SQTY INTEGER,
 ROL INTEGER,
 MOQ INTEGER);

 ---- Customer Table
 CREATE TABLE CUST
(CID CHAR(5),
 CNAME VARCHAR(20) NOT NULL,
 ADDRESS VARCHAR(40) NOT NULL,
 CITY VARCHAR(20) NOT NULL,
 PHONE VARCHAR(15) NOT NULL,
 EMAIL VARCHAR(30) NOT NULL,
 DOB DATE);

 ------ Orders Table
 CREATE TABLE ORDERS
(OID CHAR(5),
 ODATE DATE,
 PID CHAR(5),
 CID CHAR(5),
 OQTY INTEGER);

 ----------------------------------------

 ----- Implement Constraints on different Table
 
 ------------------------------------------

--- SUPPLIER Table-----

----Add default constraint to field SCITY
ALTER TABLE SUPPLIER
Add CONSTRAINT DCity DEFAULT 'DELHI' for SCITY;


---- Add unique constraint to field SPHONE
ALTER TABLE SUPPLIER
ADD CONSTRAINT UPhone UNIQUE(SPHONE);


----- PRODUCT Table--------

---Apply constraint to check for condition if price is greater than 0
ALTER TABLE PRODUCT
ADD CONSTRAINT CKPrice CHECK (PRICE > 0);

---Apply constraint to check for different values in category field 
ALTER TABLE PRODUCT
ADD CONSTRAINT CKCat CHECK (CATEGORY IN ('Information Technology', 'Home Appliances', 'Health Care'));


---- STOCK Table-----

------Apply constraint to check for condition if SQTY is >= 0
ALTER TABLE STOCK
ADD CONSTRAINT CKSQTY CHECK (SQTY >= 0);

------Apply constraint to check for condition if ROL >0
ALTER TABLE STOCK
ADD CONSTRAINT CKROL CHECK (ROL > 0);

------Apply constraint to check for condition if MOQ is >= 5
ALTER TABLE STOCK
ADD CONSTRAINT CKMOQ CHECK (MOQ >= 5);


-----CUST Table------

------Apply constraint to check for condition if DOB < 1-JAN-2000
ALTER TABLE CUST
ADD CONSTRAINT CKDOB CHECK (DOB < '1-JAN-2000');


---- ORDERS Table-------

------Apply constraint to check for condition if OQTY is >= 1
ALTER TABLE ORDERS
ADD CONSTRAINT CKOQTY CHECK (OQTY >= 1);


------Implement Primary Key--------

-------------------------------------

---ADD constraint NOT NULL  to the field SID,PID,CID,OID 

ALTER TABLE SUPPLIER            ------- SUPPLIER TABLE
ALTER COLUMN SID CHAR(5) NOT NULL;

ALTER TABLE PRODUCT             ------- PRODUCT TABLE
ALTER COLUMN PID CHAR(5) NOT NULL;

ALTER TABLE CUST                ------- CUST TABLE
ALTER COLUMN CID CHAR(5) NOT NULL;

ALTER TABLE ORDERS              ------- ORDERS TABLE
ALTER COLUMN OID CHAR(5) NOT NULL;


---Add constraint Primary Key to different field across different table

ALTER TABLE SUPPLIER
ADD CONSTRAINT PKSID PRIMARY KEY(SID);

ALTER TABLE PRODUCT
ADD CONSTRAINT PKPID PRIMARY KEY(PID);

ALTER TABLE CUST
ADD CONSTRAINT PKCID PRIMARY KEY(CID);

ALTER TABLE ORDERS
ADD CONSTRAINT PKOID PRIMARY KEY(OID);


-------- Implement Foreign Key--------

-----------------------------------------

----- PRODUCT Table

----Add constraint Foreign Key to the field SID 
ALTER TABLE PRODUCT
ADD CONSTRAINT FKSID Foreign Key (SID) REFERENCES SUPPLIER(SID);

----- STOCK Table

----Add constraint Foreign Key to the field PID 
ALTER TABLE STOCK
ADD CONSTRAINT FKPID Foreign Key (PID) REFERENCES PRODUCT(PID);

----- ORDERS Table

----Add constraint Foreign Key to the field PID and CID
ALTER TABLE ORDERS
ADD CONSTRAINT FK1PID Foreign Key (PID) REFERENCES PRODUCT(PID);

ALTER TABLE ORDERS
ADD CONSTRAINT FKCID Foreign Key (CID) REFERENCES CUST(CID);


------ Verify Tables--------

------------------------------

SELECT * FROM SUPPLIER;
SELECT * FROM PRODUCT;
SELECT * FROM STOCK;
SELECT * FROM CUST;
SELECT * FROM ORDERS;


------- Insert Data--------

-----------------------------

---- Inserting data into SUPPLIER Table

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0001' , 'Ramesh Gupta', 'Vasant Vihar' , '8876724356', 'RG@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0002' , 'Ramesh Gupta', 'Vasant Vihar' , '8876724656', 'RG@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0003' , 'Kiran Kumar', 'New Friends Colony' , '9976742156', 'KK@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0004' , 'Suresh Sharma', 'Gulmohar Park' , '8879656016', 'SS@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0005' , 'Srikanth Jain', 'Lajpat Nagar' , '9029010790', 'SJ@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0006' , 'Manish Kapoor', 'Old Delhi Road' , '9939599729', 'MK@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0007' , 'Rahul Verma', 'Patel Nagar' , '9546278119', 'RV@gmail.com');

INSERT INTO SUPPLIER(SID, SNAME, SADD, SPHONE, EMAIL ) VALUES
('S0008' , 'Sachin Desai', 'Hauz Khas' , '8876634521', 'SC@gmail.com');


---- Update fields
UPDATE SUPPLIER SET SNAME = 'Kishore Shah' WHERE SID= 'S0002';
UPDATE SUPPLIER SET EMAIL = 'KS@yahoomail.com' WHERE SID= 'S0002';


---- Inserting data into PRODUCT Table

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0001' , 'Zebronics ZEB-KM2100 Multimedia USB Keyboard', 879 , 'Information Technology', 'S0001');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0002' , 'Dell MS116 Wired Optical Mouse', 479 , 'Information Technology', 'S0002');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0003' , 'Pigeon Brewster Coffee Maker, 600 Watt', 1099 , 'Home Appliances', 'S0003');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0004' , 'FILTRA 3-Ply Ear Loop Surgical Mask ', 179 , 'Health Care', 'S0004');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0005' , 'boAt Rockerz 425 Bluetooth Wireless Headphone', 1200 , 'Information Technology', 'S0005');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0006' , 'Faber 60 cm 1000 m³/hr T-Shape Kitchen Chimney', 6990 , 'Home Appliances', 'S0006');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0007' , 'Apple iPad (10th Generation)', 28999 , 'Information Technology', 'S0007');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0008' , 'Dettol Germ Protection Hand Sanitizer', 197 , 'Health Care', 'S0008');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0009' , 'Tata 1mg Clinically tested Blood Pressure Monitor', 1850 , 'Health Care', 'S0001');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0010' , 'Wonderchef Oven Toaster Griller (OTG) - 60 litres', 11999 , 'Home Appliances', 'S0002');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0011' , 'Seagate Expansion 2TB External HDD', 7249 , 'Information Technology', 'S0003');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0012' , 'Tata 1mg Flexible Tip Digital Thermometer', 230 , 'Health Care', 'S0004');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0013' , 'Philips HL7756/01 750 Watt Mixer Grinder', 2999 , 'Home Appliances', 'S0005');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0014' , 'LG 108 cm (43 inches) 4K Ultra HD Smart LED TV', 30990 , 'Home Appliances', 'S0006');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0015' , 'Dell15 Thin & Light Laptop,Intel Core i5,16GB DDR4', 50990 , 'Information Technology', 'S0007');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0016' , '3M Littmann Classic III Monitoring Stethoscope', 9875 , 'Health Care', 'S0008');

INSERT INTO PRODUCT(PID, PDESC, PRICE, CATEGORY, SID ) VALUES
('P0017' , 'Whirlpool 235L FrostFree Triple-Door Refrigerator', 25990 , 'Home Appliances', 'S0001');


---- Inserting data into STOCK Table

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0001' , 10, 15, 6);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0002' , 7, 12, 5 );

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0003' , 8, 8, 6  );

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0004' , 20, 11, 10);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0005' , 15, 10, 11);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0006' , 7, 8, 6);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0007' , 10, 9, 8);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0008' , 40, 12, 20);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0009' , 15, 10, 11);

INSERT INTO STOCK(PID, SQTY, ROL, MOQ ) VALUES
('P0010' , 15, 11, 12);


------ Inserting data into CUST Table

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0001' , 'Ankit Chawala', 'ATS Sector 150 ' , 'Noida', '8874324356', 'AC@gmail.com', '2-JUL-1985');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0002' , 'Shivani Das', 'Runwal Greens Mulund' , 'Mumbai', '8822724356', 'SD@gmail.com', '13-AUG-1984');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0003' , 'Nita Desai', '34 New town ' , 'Kolkata', '9876524356', 'NG@yahoomail.com', '28-SEP-1999');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0004' , 'Laxman Nair', 'Green Field Andheri', 'Mumbai', '8877788226', 'LN@gmail.com', '1-DEC-1998');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0005' , 'Pawan Agarwal', 'Vasant Avenue Pimple S', 'Pune', '9776714356', 'PG@yahoomail.com', '7-MAR-1985');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0006' , 'Supriya Singh', 'Gautam Nagar' , 'Delhi', '8800724356', 'SS@gmail.com', '20-DEC-1982');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0007' , 'Shailesh Pathak', '4 Kothrud Road' , 'Pune', '8906724356', 'SP@yahoomail.com', '27-MAR-1984');

INSERT INTO CUST(CID, CNAME, ADDRESS, CITY, PHONE, EMAIL, DOB ) VALUES
('C0008' , 'Reena Ahuja', 'Vasant Vihar' ,'Delhi', '8876788926', 'RA@gmail.com', '27-JAN-1995');


------ Inserting data into ORDERS Table

INSERT INTO ORDERS(OID, ODATE, PID, CID, OQTY) VALUES
('O0001' , '3-JAN-2025', 'P0003', 'C0004', 3);

INSERT INTO ORDERS(OID, ODATE, PID, CID, OQTY) VALUES
('O0002' , '23-JAN-2025', 'P0010', 'C0002', 2);

INSERT INTO ORDERS(OID, ODATE, PID, CID, OQTY) VALUES
('O0003' , '12-FEB-2025', 'P0007', 'C0001', 5);

INSERT INTO ORDERS(OID, ODATE, PID, CID, OQTY) VALUES
('O0004' , '16-MAR-2025', 'P0002', 'C0003', 4);

INSERT INTO ORDERS(OID, ODATE, PID, CID, OQTY) VALUES
('O0005' , '30-JAN-2025', 'P0009', 'C0007', 8);


---------- 25 March Assignment
--------------------------------

---- Display PID, PDESC, CATEGORY, SNAME and SCITY from PRODUCT and SUPPLIER table

SELECT PRODUCT.PID, PRODUCT.PDESC, PRODUCT.CATEGORY, SUPPLIER.SNAME, SUPPLIER.SCITY
FROM PRODUCT 
INNER JOIN SUPPLIER
ON PRODUCT.SID = SUPPLIER.SID;


-----BELOW IS THE EXAMPLE OF THREE TABLE JOINS------
----------------------------------------------------


----- Display OID, ODATE, CNAME, CADDRESS , CPHONE, PDESC, PRICE, OQTY, AMT
SELECT ORDERS.OID, ORDERS.ODATE, CUST.CNAME, CUST.ADDRESS, CUST.PHONE, PRODUCT.PDESC, PRODUCT.PRICE, ORDERS.OQTY, (PRODUCT.PRICE * ORDERS.OQTY) AS 'AMT'
FROM PRODUCT 
INNER JOIN ORDERS
ON PRODUCT.PID = ORDERS.PID
INNER JOIN CUST
ON ORDERS.CID = CUST.CID;



---------- Assignment Day 6----------
-------------------------------------

--Q) Create a view BILL. It should display OID,ODATE,CNAME,ADDRESS,PHONE,PDESC,PRICE,OQTY,AMOUNT

CREATE VIEW BILL
AS
SELECT OID, ODATE, CNAME, ADDRESS, PHONE, PDESC, PRICE, OQTY, (PRICE * OQTY) AS AMOUNT
FROM CUST
INNER JOIN ORDERS
ON CUST.CID = ORDERS.CID
INNER JOIN PRODUCT
ON PRODUCT.PID = ORDERS.PID;

SELECT * FROM BILL;


------------ Assignment Day 10----------------
-----------------------------------------------

----- Dropping all created procedure for INVENTORY STRUCTURE

DROP PROCEDURE ADDSUPPLIER;
DROP PROCEDURE ADDPRO;
DROP PROCEDURE ADDCUST;
DROP PROCEDURE ADDORDER;


----- create a function for auto generation of 5 characters alpha numberic ID. It should accept 2 parameters A character and the number and return the ID
----- by concatanating the character,required zeros and the specified number.

CREATE FUNCTION ID (@C as CHAR(1) , @I AS INT)
RETURNS CHAR(5)
AS
BEGIN
    DECLARE @ID AS CHAR(5);
    
    IF @I< 10
        SET @ID = CONCAT(@C, '000', @I);
    ELSE IF @I <100
        SET @ID = CONCAT( @C, '00', @I);
    ELSE IF @I <1000
        SET @ID = CONCAT( @C, '0', @I);
    ELSE IF @I< 10000
        SET @ID = CONCAT(@C, @I);
    ELSE
        SET @ID = 'NA';

    RETURN @ID
END
    
SELECT DBO.ID('0', 72114);


----- Create sequence for SID (SUPPLIER Table)
CREATE SEQUENCE SIDSEQ
AS INT
START WITH 10
INCREMENT BY 1;


----- ADDSUPPLIER - Should add the supplier in the supplier table and display the details of the new supplier added.

CREATE PROCEDURE ADDSUPPLIER @SN AS VARCHAR(30), @SADD AS VARCHAR(40), @SCITY AS VARCHAR(30), @SPH AS VARCHAR(15), @SEM AS VARCHAR(50)
AS
BEGIN

    DECLARE @I AS INT;
    DECLARE @ID AS CHAR(5);

    SET @I = (NEXT VALUE FOR SIDSEQ);
    SET @ID = DBO.ID('S', @I);

    INSERT INTO SUPPLIER
    VALUES(@ID, @SN, @SADD, @SCITY, @SPH, @SEM)

    SELECT * FROM SUPPLIER;

END;

----- Insert values into table SUPPLIER for procedure ADDSUPPLIER

ADDSUPPLIER  'Rakesh Singh', 'Patel Nagar', 'DELHI', '9864556211', 'RS1@yahoomail.com';

ADDSUPPLIER  'Swati paradhe', 'Old Delhi', 'DELHI', '8864556210', 'SWS@gmail.com';


----- Create sequence for PID (PRODUCT Table)
CREATE SEQUENCE PIDSEQ
AS INT
START WITH 21
INCREMENT BY 1;

-----ADDPRO - should add the product in the product table and display the details of the new product added

CREATE PROCEDURE ADDPRO @PDESC AS VARCHAR(60), @PP AS INT, @PCAT AS VARCHAR(30), @SID AS CHAR(5)
AS
BEGIN

    DECLARE @I AS INT;
    DECLARE @ID AS CHAR(5);

    SET @I = (NEXT VALUE FOR PIDSEQ);
    SET @ID = DBO.ID('P', @I);

    INSERT INTO PRODUCT
    VALUES(@ID, @PDESC, @PP, @PCAT, @SID)

    SELECT * FROM PRODUCT;

END;

----- Insert values into table PRODUCT for procedure ADDPROD

ADDPRO 'Murphy Richard Mixer', 15000, 'Home Appliances', 'S0004';
ADDPRO 'Alexa', 2500, 'Information Technology', 'S0006';


----- Create sequence for CID (CUST Table)
CREATE SEQUENCE CIDSEQ
AS INT
START WITH 12
INCREMENT BY 1;

----ADDCUST - should add the customer in the customer table and display the details of the new customer added

CREATE PROCEDURE ADDCUST  @CN AS VARCHAR(30), @CADD AS VARCHAR(40), @CCITY AS VARCHAR(30), @CPH AS CHAR(15), @CEM AS VARCHAR(15), @CDOB AS DATE
AS
BEGIN

    DECLARE @I AS INT;
    DECLARE @ID AS CHAR(5);

    SET @I = (NEXT VALUE FOR CIDSEQ);
    SET @ID = DBO.ID('C', @I);

    INSERT INTO CUST
    VALUES(@ID, @CN, @CADD, @CCITY, @CPH, @CEM, @CDOB)

    SELECT * FROM CUST;

END;

----- Insert values into table CUST for procedure ADDCUST

ADDCUST 'Pallavi Sinha', 'Nerul', 'Mumbai', '9932412143', 'PS02@gmail.com', '07-Mar-1985';
ADDCUST 'Ankit chavan', Colaba, 'Mumbai', '9653332143', 'AC@gmail.com', '01-JULY-1985';


----- Create sequence for OID (ORDERS Table)
CREATE SEQUENCE OIDSEQ
AS INT
START WITH 6
INCREMENT BY 1;

----ADDORDER - should add the order in the orders table and display the details of the new order.Order date should be current
--------------- date and should come automatically


CREATE PROCEDURE ADDORDER  @PID AS CHAR(5) , @CID AS CHAR(5), @OQTY AS INT
AS
BEGIN

    DECLARE @I AS INT;
    DECLARE @ID AS CHAR(5);

    SET @I = (NEXT VALUE FOR OIDSEQ);
    SET @ID = DBO.ID('O', @I);

    INSERT INTO ORDERS
    VALUES(@ID, GETDATE(), @PID, @CID, @OQTY);

     

END;

----- Insert values into table ORDERS for procedure ADDORDER
ADDORDER 'P0006', 'C0003', 3;
ADDORDER 'P0001', 'C0004', 2;




------------------ TRIGGERS-----------------------------
--------------------------------------------------------

-----A1) Implement the below triggers on the INVENTORY STRUCTURE

----- Whenever the order is placed the stock should be updated. Also the acceptability of order should be dependent on availability of stock
----- In case of change in the ordered quantity the stock should also be updated dependent on the availability of stock.


 Select * from ORDERS;
 SELECT * from STOCK;

SELECT * FROM PRODUCT;
SELECT * FROM STOCK;

---- Trigger to update the stock when order is inserted

CREATE TRIGGER ORDER_INSERTED
ON ORDERS
FOR INSERT
AS
BEGIN
    UPDATE STOCK SET SQTY = SQTY - (SELECT OQTY FROM INSERTED)
    WHERE PID = ( SELECT PID FROM INSERTED);
END;


------ Insert the order of 5 quantity for product P0001 

INSERT INTO ORDERS(OID, ODATE, PID, CID, OQTY) VALUES
('O0010' , '13-JAN-2025', 'P0002', 'C0005',4 );

----Trigger to delete the stock if the product is deleted from the inventory

CREATE TRIGGER PRODUCT_DELETED
ON PRODUCT
FOR DELETE
AS
BEGIN
    DELETE FROM STOCK WHERE PID = (SELECT PID FROM DELETED)
   
END;

DELETE FROM PRODUCT WHERE PID = 'P0003';   ----- this statement is not working because of FKID

----- Trigger to update the stock quantity when order quantity is updated
CREATE TRIGGER STOCK_UPDATED
ON ORDERS
FOR UPDATE
AS
BEGIN

    SET NOCOUNT ON;
    DECLARE @OQ INT;
    DECLARE @NQ INT;
    SET @OQ = (SELECT OQTY from DELETED);
    SET @NQ = (SELECT OQTY from INSERTED);

    UPDATE STOCK SET SQTY = SQTY +@OQ - @NQ
    WHERE PID = (SELECT PID FROM INSERTED)
END;

UPDATE ORDERS SET OQTY = 5 WHERE PID= 'P0010';
UPDATE ORDERS SET OQTY = 15 WHERE OID= 'O0006';


------------------------------------------------------------------------------
----Create the procedures for below reports

------ DAILY REPORT - Should display the details of the transactions done during the day

----- Procedure syntax works with AS and also AS BEGIN END

DROP PROCEDURE DAILYREPORT;

CREATE PROCEDURE DAILYREPORT @DATE DATE
AS

    SELECT OID, ODATE, OQTY,PRODUCT.PID, PDESC,PRICE * OQTY AS 'AMT'
    FROM PRODUCT 
    INNER JOIN ORDERS
    ON PRODUCT.PID = ORDERS.PID
    WHERE ODATE = @DATE;

--- Execute DAILYREPORT procedure

DAILYREPORT '30-JAN-2025';


------ Should generate the bill for the specified order number

DROP PROCEDURE BILLS;

CREATE PROCEDURE BILLS @OID CHAR(5)
AS
    SELECT OID, ODATE, OQTY, CNAME, ADDRESS, CITY, PHONE,PDESC,CATEGORY, PRICE * OQTY AS 'AMOUNT'
    FROM ORDERS
    INNER JOIN CUST
    ON ORDERS.CID = CUST.CID
    INNER JOIN PRODUCT
    ON PRODUCT.PID = ORDERS.PID
    WHERE ORDERS.OID = @OID;


BILLS 'O0004';


-------- CUSTOMER LEDGER- Should give the details of all the transactions done by the specified customer

CREATE PROCEDURE CUSTOMER_LEDGER  @CID CHAR(5)
AS 
    SELECT CUST.CID,OID, ODATE, OQTY, CNAME, ADDRESS, CITY, PHONE,PDESC,CATEGORY, PRICE * OQTY AS 'AMOUNT'
    FROM ORDERS
    INNER JOIN CUST
    ON ORDERS.CID = CUST.CID
    INNER JOIN PRODUCT
    ON PRODUCT.PID = ORDERS.PID
    WHERE CUST.CID = @CID;

CUSTOMER_LEDGER 'C0007';


----------- SUPPLIER REPORT- Should display the details of the products supplied by the specified supplier 

DROP PROCEDURE SUPPLIER_REPORT;
CREATE PROCEDURE SUPPLIER_REPORT @SID CHAR(5)
AS
    SELECT PID,PDESC,CATEGORY,PRICE,SUPPLIER.SID,SNAME
    FROM SUPPLIER
    INNER JOIN PRODUCT
    ON SUPPLIER.SID = PRODUCT.SID
    WHERE SUPPLIER.SID = @SID;

SUPPLIER_REPORT 'S0003';


------------------------------------------------------------------------------------------------------------
------Create a purchase table containing PID,SID,PQTY,DOP. It will be used to automatically generate the purchase order

CREATE TABLE PURCHASE
(PID CHAR(5) NOT NULL Foreign Key REFERENCES PRODUCT(PID),  ---- Product ID reference
 SID CHAR(5) NOT NULL Foreign Key REFERENCES SUPPLIER(SID), ---- Supplier ID reference
 PQTY INT,
 DOP DATE );

 SELECT * FROM PURCHASE;

------ Whenever the order is placed and the updated stock quantity goes below the ROL, entry should be made in the purchase table

CREATE TRIGGER ORDER_INSERTED_Purchase
ON ORDERS
FOR INSERT
AS
BEGIN
    UPDATE STOCK SET SQTY = SQTY - (SELECT OQTY FROM INSERTED)
    WHERE PID = ( SELECT PID FROM INSERTED);
END;

