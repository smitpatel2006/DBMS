USE SMIT_25030601003
            ---LAB 16
            
CREATE TABLE CRICKET
(
    NAME VARCHAR(50),
    CITY VARCHAR(30),
    AGE INT
)
INSERT INTO CRICKET
VALUES
('Sachin Tendulkar', 'Mumbai', 30),
('Rahul Dravid' ,'Bombay' ,35),
('M. S. Dhoni' ,'Jharkhand' ,31),
('Suresh Raina' ,'Gujarat' ,30)

        -- Part – A
-- 1. Create table World cup from cricket with all the columns.
SELECT * INTO WORLD_CUP FROM CRICKET
SELECT * FROM WORLD_CUP
-- 2. Create table T20 from cricket with first two columns with no data.
SELECT NAME,CITY INTO T20 FROM CRICKET
WHERE 1=2
SELECT * FROM T20
-- 3. Create table IPL From Cricket with No Data.
SELECT * INTO IPL FROM CRICKET
WHERE 1=2
-- 4. Insert the Data into IPL from Cricket Whose Second Character Should Be ‘A’ And String Should Have At least 7 Characters in Cricket Name Field.
SELECT * INTO IPL2 FROM CRICKET
WHERE NAME  LIKE '_A%' AND LEN(NAME)>=7
SELECT * FROM IPL2
-- 5. Delete All the Rows From IPL.
DELETE  FROM IPL 
-- 6. Delete the Detail of Cricketer Whose City is Jharkhand.
SELECT * FROM CRICKET
DELETE FROM CRICKET WHERE CITY='JHARKHAND'
-- 7. Rename the Table IPL to IPL2018.
EXEC SP_RENAME 'IPL','IPL2018'
-- 8. Destroy table T20 with All the Data.
DROP TABLE T20


CREATE TABLE SalesRecords
(
    OrderID INT PRIMARY KEY,
    ProductID INT,
ProductName VARCHAR(50),
Qty INT,
SaleDate DATE,
Region VARCHAR(50)
)
INSERT INTO SalesRecords
VALUES
(1 ,10, 'Laptop' ,25, '2025-10-01', 'North'),
(2 ,20, 'Monitor', 60 ,'2025-10-05','South'),
(3 ,30, 'Keyboard', 150, '2025-10-10', 'East'),
(4 ,10 ,'Laptop' ,10, '2025-10-15' ,'West'),
(5 ,40 ,'Mouse' ,45 ,'2025-10-20' ,'North'),
(6 ,50 ,'Webcam' ,55 ,'2025-10-25' ,'South'),
(7, 60, 'Speaker', 20, '2025-10-30','East'),
(8 ,20 ,'Monitor' ,70 ,'2025-11-01', 'West')
SELECT * from SalesRecords

            -- Part – B
-- 1. Create a full backup of the SalesRecords table and name it SalesRecords_Backup_Full as a new table.
SELECT * INTO SalesRecords_Backup_Full FROM SalesRecords

-- 2. Create a table SalesInfo from the SalesRecords table with only the OrderID, ProductName, and Quantity columns.
SELECT ORDERID,ProductName,QTY INTO SalesInfo FROM SalesRecords
-- 3. Create a new empty table with the same schema as SalesRecords and name it SalesRecords_Empty.
SELECT * INTO SalesRecords_Empty FROM SalesRecords
WHERE 1=2


            -- Part – C
-- 4. Create a table Sales_North_West from the SalesRecords table containing only the sales records for the North and West regions.
SELECT * INTO Sales_North_West FROM SalesRecords
where Region ='North' or Region ='west'
-- 5. Create a table Product_Summary from the SalesRecords table that summarizes the total quantity sold
SELECT ProductName,sum(qty) as totaL into Product_Summary3 from SalesRecords
GROUP by ProductName
 SELECT * FROM Product_Summary3
SELECT distinct (Productname) from SalesRecords
-- for each product.
-- 6. Create an archive table for all sales made before Oct 15, 2025.
SELECT * INTO ARCHIVE FROM SalesRecords
WHERE SaleDate < '2025-10-15'
SELECT * FROM ARCHIVE