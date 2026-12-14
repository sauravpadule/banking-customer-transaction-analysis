/*
====================================================
PROJECT: Banking Customer & Transaction Analysis
DATABASE: Banking_Analysis
TOOL: MySQL Workbench

PROJECT OBJECTIVE:
Analyze customer details, account balances,
bank transactions and loan information.

TABLES:
1. Customers
2. Accounts
3. Transactions
4. Loans

SKILLS USED:
SQL, Joins, Aggregate Functions, Subqueries,
CTEs, Window Functions, CASE WHEN

====================================================
*/

CREATE DATABASE Banking_Analysis;
USE Banking_Analysis;

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    Phone VARCHAR(15),
    Join_Date DATE );
    
    CREATE TABLE Accounts (
    Account_ID INT PRIMARY KEY,
    Customer_ID INT,
    Account_Type VARCHAR(30),
    Balance DECIMAL(12,2),
    Open_Date DATE,
    Status VARCHAR(20),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID) );
    
    CREATE TABLE Transactions (
    Transaction_ID INT PRIMARY KEY,
    Account_ID INT,
    Transaction_Type VARCHAR(20),
    Amount DECIMAL(12,2),
    Transaction_Date DATETIME,
    Description VARCHAR(150),
    FOREIGN KEY (Account_ID) REFERENCES Accounts(Account_ID) );
    
    CREATE TABLE Loans (
    Loan_ID INT PRIMARY KEY,
    Customer_ID INT,
    Loan_Type VARCHAR(50),
    Loan_Amount DECIMAL(12,2),
    Interest_Rate DECIMAL(5,2),
    Loan_Status VARCHAR(20),
    Issue_Date DATE,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID) );

INSERT INTO Customers VALUES
(1,'Rahul Sharma',28,'Male','Pune','9876543210','2023-01-15'),
(2,'Priya Patel',25,'Female','Mumbai','9876543211','2023-02-10'),
(3,'Amit Verma',35,'Male','Delhi','9876543212','2022-05-20'),
(4,'Sneha Joshi',30,'Female','Pune','9876543213','2023-04-12'),
(5,'Rohan Mehta',40,'Male','Mumbai','9876543214','2021-08-18'),
(6,'Neha Singh',27,'Female','Delhi','9876543215','2023-06-22'),
(7,'Vikas Kumar',32,'Male','Bangalore','9876543216','2022-09-11'),
(8,'Anjali Desai',29,'Female','Pune','9876543217','2022-11-05'),
(9,'Karan Shah',45,'Male','Mumbai','9876543218','2021-03-14'),
(10,'Pooja Gupta',26,'Female','Delhi','9876543219','2023-07-19'),
(11,'Sahil Patil',31,'Male','Pune','9876543220','2022-12-01'),
(12,'Meera Nair',34,'Female','Bangalore','9876543221','2021-06-25'),
(13,'Arjun Rao',38,'Male','Hyderabad','9876543222','2022-02-17'),
(14,'Kavita More',24,'Female','Pune','9876543223','2023-09-08'),
(15,'Nitin Yadav',42,'Male','Delhi','9876543224','2021-10-30'),
(16,'Riya Kapoor',29,'Female','Mumbai','9876543225','2022-04-21'),
(17,'Manoj Kulkarni',36,'Male','Bangalore','9876543226','2022-07-13'),
(18,'Simran Kaur',27,'Female','Hyderabad','9876543227','2023-05-16'),
(19,'Deepak Mishra',39,'Male','Pune','9876543228','2021-12-09'),
(20,'Isha Malhotra',33,'Female','Mumbai','9876543229','2022-10-27'),
(21,'Varun Deshmukh',30,'Male','Pune','9876543230','2023-03-12'),
(22,'Aarti Shah',28,'Female','Mumbai','9876543231','2022-08-19'),
(23,'Ramesh Gupta',46,'Male','Delhi','9876543232','2021-01-10'),
(24,'Divya Reddy',31,'Female','Hyderabad','9876543233','2023-11-05'),
(25,'Akash Jain',26,'Male','Bangalore','9876543234','2022-06-15'),
(26,'Nisha Pawar',35,'Female','Pune','9876543235','2021-09-22'),
(27,'Suresh Iyer',41,'Male','Chennai','9876543236','2022-03-18'),
(28,'Tanya Sinha',24,'Female','Delhi','9876543237','2023-10-11'),
(29,'Mohit Bansal',33,'Male','Mumbai','9876543238','2021-07-07'),
(30,'Pallavi Rao',29,'Female','Bangalore','9876543239','2022-12-14'),
(31,'Gaurav Mishra',37,'Male','Lucknow','9876543240','2021-05-09'),
(32,'Shweta Kulkarni',32,'Female','Pune','9876543241','2023-02-28'),
(33,'Abhishek Das',28,'Male','Kolkata','9876543242','2022-01-16'),
(34,'Komal Arora',26,'Female','Delhi','9876543243','2023-08-20'),
(35,'Pranav Joshi',44,'Male','Mumbai','9876543244','2021-04-13'),
(36,'Mansi Shah',30,'Female','Ahmedabad','9876543245','2022-11-24'),
(37,'Rajat Malhotra',34,'Male','Chandigarh','9876543246','2023-06-08'),
(38,'Sonal Patil',27,'Female','Pune','9876543247','2022-05-17'),
(39,'Harish Kumar',48,'Male','Jaipur','9876543248','2021-02-21'),
(40,'Ritika Sen',25,'Female','Kolkata','9876543249','2023-12-01'),
(41,'Kunal Mehta',36,'Male','Mumbai','9876543250','2022-09-14'),
(42,'Priti Nair',31,'Female','Chennai','9876543251','2021-11-19'),
(43,'Sandeep Rao',43,'Male','Hyderabad','9876543252','2022-07-26'),
(44,'Ayesha Khan',29,'Female','Delhi','9876543253','2023-04-05'),
(45,'Naveen Reddy',38,'Male','Bangalore','9876543254','2021-08-30'),
(46,'Bhavna Joshi',33,'Female','Pune','9876543255','2022-10-12'),
(47,'Tarun Sethi',27,'Male','Chandigarh','9876543256','2023-01-25'),
(48,'Rekha Sharma',40,'Female','Jaipur','9876543257','2021-06-16'),
(49,'Yash Patel',24,'Male','Ahmedabad','9876543258','2023-09-19'),
(50,'Ananya Bose',35,'Female','Kolkata','9876543259','2022-04-03');

INSERT INTO Accounts VALUES
(101,1,'Savings',50000,'2023-01-20','Active'),
(102,2,'Current',120000,'2023-02-15','Active'),
(103,3,'Savings',75000,'2022-06-01','Active'),
(104,4,'Salary',45000,'2023-04-18','Active'),
(105,5,'Savings',200000,'2021-09-01','Active'),
(106,6,'Salary',65000,'2023-07-01','Active'),
(107,7,'Current',150000,'2022-10-01','Active'),
(108,8,'Savings',85000,'2022-11-15','Active'),
(109,9,'Current',300000,'2021-04-01','Active'),
(110,10,'Savings',55000,'2023-08-01','Active'),
(111,11,'Salary',70000,'2023-01-05','Active'),
(112,12,'Savings',95000,'2021-07-01','Active'),
(113,13,'Current',180000,'2022-03-01','Active'),
(114,14,'Savings',40000,'2023-09-15','Active'),
(115,15,'Current',250000,'2021-11-01','Active'),
(116,16,'Salary',60000,'2022-05-01','Active'),
(117,17,'Savings',110000,'2022-08-01','Active'),
(118,18,'Salary',52000,'2023-06-01','Active'),
(119,19,'Current',160000,'2022-01-01','Active'),
(120,20,'Savings',90000,'2022-11-01','Active'),
(121,21,'Savings',65000,'2023-03-20','Active'),
(122,22,'Current',140000,'2022-09-01','Active'),
(123,23,'Savings',210000,'2021-02-01','Active'),
(124,24,'Salary',58000,'2023-11-10','Active'),
(125,25,'Savings',80000,'2022-07-01','Active'),
(126,26,'Current',175000,'2021-10-01','Active'),
(127,27,'Savings',130000,'2022-04-01','Active'),
(128,28,'Salary',47000,'2023-10-15','Active'),
(129,29,'Current',190000,'2021-08-01','Active'),
(130,30,'Savings',72000,'2023-01-01','Active'),
(131,31,'Savings',125000,'2021-06-01','Active'),
(132,32,'Salary',68000,'2023-03-01','Active'),
(133,33,'Current',155000,'2022-02-01','Active'),
(134,34,'Savings',49000,'2023-09-01','Active'),
(135,35,'Current',280000,'2021-05-01','Active'),
(136,36,'Savings',87000,'2022-12-01','Active'),
(137,37,'Salary',73000,'2023-07-01','Active'),
(138,38,'Savings',61000,'2022-06-01','Active'),
(139,39,'Current',320000,'2021-03-01','Active'),
(140,40,'Savings',54000,'2023-12-05','Active'),
(141,41,'Current',165000,'2022-10-01','Active'),
(142,42,'Salary',59000,'2021-12-01','Active'),
(143,43,'Savings',145000,'2022-08-01','Active'),
(144,44,'Salary',63000,'2023-05-01','Active'),
(145,45,'Current',220000,'2021-09-01','Active'),
(146,46,'Savings',76000,'2022-11-01','Active'),
(147,47,'Salary',51000,'2023-02-01','Active'),
(148,48,'Savings',135000,'2021-07-01','Active'),
(149,49,'Current',98000,'2023-10-01','Active'),
(150,50,'Savings',115000,'2022-05-01','Active'),
(151,1,'Fixed Deposit',100000,'2024-01-10','Active'),
(152,2,'Savings',30000,'2024-02-12','Active'),
(153,3,'Salary',62000,'2024-03-15','Active'),
(154,4,'Fixed Deposit',80000,'2024-01-22','Active'),
(155,5,'Current',175000,'2024-04-05','Active'),
(156,10,'Salary',42000,'2024-02-18','Active'),
(157,15,'Savings',90000,'2024-03-10','Active'),
(158,20,'Fixed Deposit',150000,'2024-04-20','Active'),
(159,25,'Current',125000,'2024-05-01','Active'),
(160,30,'Savings',65000,'2024-05-15','Active');

INSERT INTO Transactions VALUES
(1,101,'Deposit',15000,'2024-01-05 10:30:00','Salary Credit'),
(2,102,'Withdrawal',5000,'2024-01-06 12:15:00','ATM Withdrawal'),
(3,103,'Transfer',10000,'2024-01-07 14:20:00','Fund Transfer'),
(4,104,'Deposit',25000,'2024-01-08 09:10:00','Salary Credit'),
(5,105,'Withdrawal',8000,'2024-01-09 16:45:00','Shopping'),
(6,106,'Deposit',12000,'2024-01-10 11:00:00','Cash Deposit'),
(7,107,'Transfer',20000,'2024-01-11 13:30:00','Online Transfer'),
(8,108,'Withdrawal',3000,'2024-01-12 17:00:00','ATM Withdrawal'),
(9,109,'Deposit',35000,'2024-01-13 10:00:00','Business Income'),
(10,110,'Withdrawal',4500,'2024-01-14 15:20:00','Utility Payment'),
(11,111,'Deposit',18000,'2024-01-15 09:30:00','Salary Credit'),
(12,112,'Transfer',7500,'2024-01-16 12:00:00','Fund Transfer'),
(13,113,'Withdrawal',9000,'2024-01-17 14:10:00','ATM Withdrawal'),
(14,114,'Deposit',11000,'2024-01-18 10:45:00','Cash Deposit'),
(15,115,'Withdrawal',12000,'2024-01-19 16:00:00','Shopping'),
(16,116,'Deposit',22000,'2024-01-20 11:15:00','Salary Credit'),
(17,117,'Transfer',15000,'2024-01-21 13:45:00','Online Transfer'),
(18,118,'Withdrawal',2500,'2024-01-22 17:30:00','ATM Withdrawal'),
(19,119,'Deposit',30000,'2024-01-23 09:20:00','Business Income'),
(20,120,'Withdrawal',6000,'2024-01-24 15:00:00','Bill Payment'),
(21,121,'Deposit',14000,'2024-02-01 10:00:00','Salary Credit'),
(22,122,'Withdrawal',4000,'2024-02-02 12:30:00','ATM Withdrawal'),
(23,123,'Transfer',18000,'2024-02-03 14:00:00','Fund Transfer'),
(24,124,'Deposit',26000,'2024-02-04 09:45:00','Salary Credit'),
(25,125,'Withdrawal',7000,'2024-02-05 16:20:00','Shopping'),
(26,126,'Deposit',16000,'2024-02-06 11:10:00','Cash Deposit'),
(27,127,'Transfer',9000,'2024-02-07 13:00:00','Online Transfer'),
(28,128,'Withdrawal',3500,'2024-02-08 17:15:00','ATM Withdrawal'),
(29,129,'Deposit',40000,'2024-02-09 10:30:00','Business Income'),
(30,130,'Withdrawal',5500,'2024-02-10 15:45:00','Utility Payment'),
(31,131,'Deposit',19000,'2024-02-11 09:00:00','Salary Credit'),
(32,132,'Transfer',8500,'2024-02-12 12:20:00','Fund Transfer'),
(33,133,'Withdrawal',9500,'2024-02-13 14:40:00','ATM Withdrawal'),
(34,134,'Deposit',13000,'2024-02-14 10:15:00','Cash Deposit'),
(35,135,'Withdrawal',11000,'2024-02-15 16:30:00','Shopping'),
(36,136,'Deposit',24000,'2024-02-16 11:45:00','Salary Credit'),
(37,137,'Transfer',17000,'2024-02-17 13:10:00','Online Transfer'),
(38,138,'Withdrawal',2800,'2024-02-18 17:00:00','ATM Withdrawal'),
(39,139,'Deposit',32000,'2024-02-19 09:30:00','Business Income'),
(40,140,'Withdrawal',6500,'2024-02-20 15:10:00','Bill Payment'),
(41,141,'Deposit',17000,'2024-03-01 10:20:00','Salary Credit'),
(42,142,'Withdrawal',5200,'2024-03-02 12:40:00','ATM Withdrawal'),
(43,143,'Transfer',12500,'2024-03-03 14:15:00','Fund Transfer'),
(44,144,'Deposit',28000,'2024-03-04 09:30:00','Salary Credit'),
(45,145,'Withdrawal',8500,'2024-03-05 16:10:00','Shopping'),
(46,146,'Deposit',14500,'2024-03-06 11:25:00','Cash Deposit'),
(47,147,'Transfer',19500,'2024-03-07 13:50:00','Online Transfer'),
(48,148,'Withdrawal',3200,'2024-03-08 17:20:00','ATM Withdrawal'),
(49,149,'Deposit',37000,'2024-03-09 10:10:00','Business Income'),
(50,150,'Withdrawal',7200,'2024-03-10 15:30:00','Utility Payment'),
(51,151,'Deposit',21000,'2024-03-11 09:15:00','Fixed Deposit'),
(52,152,'Withdrawal',4800,'2024-03-12 12:00:00','ATM Withdrawal'),
(53,153,'Transfer',13500,'2024-03-13 14:30:00','Fund Transfer'),
(54,154,'Deposit',29000,'2024-03-14 10:40:00','Cash Deposit'),
(55,155,'Withdrawal',9200,'2024-03-15 16:50:00','Shopping'),
(56,156,'Deposit',15500,'2024-03-16 11:00:00','Salary Credit'),
(57,157,'Transfer',18500,'2024-03-17 13:20:00','Online Transfer'),
(58,158,'Withdrawal',3800,'2024-03-18 17:10:00','ATM Withdrawal'),
(59,159,'Deposit',41000,'2024-03-19 09:50:00','Business Income'),
(60,160,'Withdrawal',6800,'2024-03-20 15:40:00','Bill Payment'),
(61,101,'Deposit',12500,'2024-04-01 10:00:00','Cash Deposit'),
(62,102,'Transfer',9500,'2024-04-02 12:15:00','Fund Transfer'),
(63,103,'Withdrawal',6200,'2024-04-03 14:25:00','ATM Withdrawal'),
(64,104,'Deposit',23000,'2024-04-04 09:35:00','Salary Credit'),
(65,105,'Withdrawal',10500,'2024-04-05 16:05:00','Shopping'),
(66,106,'Deposit',17500,'2024-04-06 11:20:00','Cash Deposit'),
(67,107,'Transfer',14500,'2024-04-07 13:40:00','Online Transfer'),
(68,108,'Withdrawal',2900,'2024-04-08 17:25:00','ATM Withdrawal'),
(69,109,'Deposit',36000,'2024-04-09 10:15:00','Business Income'),
(70,110,'Withdrawal',5800,'2024-04-10 15:50:00','Utility Payment'),
(71,111,'Deposit',19500,'2024-05-01 09:10:00','Salary Credit'),
(72,112,'Withdrawal',4300,'2024-05-02 12:35:00','ATM Withdrawal'),
(73,113,'Transfer',16000,'2024-05-03 14:45:00','Fund Transfer'),
(74,114,'Deposit',13500,'2024-05-04 10:25:00','Cash Deposit'),
(75,115,'Withdrawal',11500,'2024-05-05 16:15:00','Shopping'),
(76,116,'Deposit',22500,'2024-05-06 11:30:00','Salary Credit'),
(77,117,'Transfer',20500,'2024-05-07 13:55:00','Online Transfer'),
(78,118,'Withdrawal',3100,'2024-05-08 17:05:00','ATM Withdrawal'),
(79,119,'Deposit',33000,'2024-05-09 09:40:00','Business Income'),
(80,120,'Withdrawal',7400,'2024-05-10 15:25:00','Bill Payment'),
(81,121,'Deposit',16500,'2024-06-01 10:05:00','Salary Credit'),
(82,122,'Withdrawal',5100,'2024-06-02 12:45:00','ATM Withdrawal'),
(83,123,'Transfer',15500,'2024-06-03 14:05:00','Fund Transfer'),
(84,124,'Deposit',27500,'2024-06-04 09:55:00','Salary Credit'),
(85,125,'Withdrawal',8100,'2024-06-05 16:35:00','Shopping'),
(86,126,'Deposit',18500,'2024-06-06 11:40:00','Cash Deposit'),
(87,127,'Transfer',11500,'2024-06-07 13:15:00','Online Transfer'),
(88,128,'Withdrawal',3600,'2024-06-08 17:35:00','ATM Withdrawal'),
(89,129,'Deposit',39000,'2024-06-09 10:50:00','Business Income'),
(90,130,'Withdrawal',6900,'2024-06-10 15:55:00','Utility Payment'),
(91,131,'Deposit',20500,'2024-07-01 09:25:00','Salary Credit'),
(92,132,'Withdrawal',4700,'2024-07-02 12:50:00','ATM Withdrawal'),
(93,133,'Transfer',17500,'2024-07-03 14:35:00','Fund Transfer'),
(94,134,'Deposit',14500,'2024-07-04 10:35:00','Cash Deposit'),
(95,135,'Withdrawal',9800,'2024-07-05 16:25:00','Shopping'),
(96,136,'Deposit',24500,'2024-07-06 11:50:00','Salary Credit'),
(97,137,'Transfer',21500,'2024-07-07 13:25:00','Online Transfer'),
(98,138,'Withdrawal',3300,'2024-07-08 17:40:00','ATM Withdrawal'),
(99,139,'Deposit',42000,'2024-07-09 10:55:00','Business Income'),
(100,140,'Withdrawal',7600,'2024-07-10 15:35:00','Bill Payment'); 

SELECT
    Transaction_Type,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM Transactions
GROUP BY Transaction_Type;  

SELECT COUNT(*) AS Total_Transactions
FROM Transactions;

INSERT INTO Loans VALUES
(1,1,'Home Loan',2500000,8.50,'Active','2023-01-10'),
(2,2,'Personal Loan',300000,11.00,'Active','2023-02-15'),
(3,3,'Car Loan',800000,9.25,'Active','2022-06-20'),
(4,4,'Education Loan',500000,7.50,'Active','2023-04-12'),
(5,5,'Home Loan',3500000,8.25,'Active','2021-08-18'),
(6,6,'Personal Loan',200000,12.00,'Closed','2023-06-22'),
(7,7,'Business Loan',1200000,10.50,'Active','2022-09-11'),
(8,8,'Gold Loan',150000,9.00,'Active','2022-11-05'),
(9,9,'Home Loan',4000000,8.00,'Active','2021-03-14'),
(10,10,'Car Loan',650000,9.50,'Active','2023-07-19'),
(11,11,'Personal Loan',250000,11.50,'Closed','2022-12-01'),
(12,12,'Education Loan',400000,7.75,'Active','2021-06-25'),
(13,13,'Business Loan',1500000,10.00,'Active','2022-02-17'),
(14,14,'Gold Loan',100000,9.25,'Active','2023-09-08'),
(15,15,'Home Loan',2800000,8.40,'Active','2021-10-30'),
(16,16,'Personal Loan',350000,11.25,'Active','2022-04-21'),
(17,17,'Car Loan',900000,9.00,'Closed','2022-07-13'),
(18,18,'Education Loan',300000,7.50,'Active','2023-05-16'),
(19,19,'Business Loan',1800000,10.75,'Active','2021-12-09'),
(20,20,'Gold Loan',200000,9.50,'Active','2022-10-27'),
(21,21,'Home Loan',2200000,8.60,'Active','2023-03-12'),
(22,22,'Personal Loan',180000,12.00,'Closed','2022-08-19'),
(23,23,'Car Loan',750000,9.30,'Active','2021-01-10'),
(24,24,'Education Loan',450000,7.80,'Active','2023-11-05'),
(25,25,'Business Loan',1000000,10.25,'Active','2022-06-15'),
(26,26,'Home Loan',3000000,8.20,'Active','2021-09-22'),
(27,27,'Gold Loan',175000,9.10,'Active','2022-03-18'),
(28,28,'Personal Loan',220000,11.75,'Closed','2023-10-11'),
(29,29,'Car Loan',950000,9.40,'Active','2021-07-07'),
(30,30,'Home Loan',2600000,8.35,'Active','2022-12-14'); 

SELECT COUNT(*) AS Total_Loans
FROM Loans;
SELECT
    (SELECT COUNT(*) FROM Customers) AS Total_Customers,
    (SELECT COUNT(*) FROM Accounts) AS Total_Accounts,
    (SELECT COUNT(*) FROM Transactions) AS Total_Transactions,
    (SELECT COUNT(*) FROM Loans) AS Total_Loans; 
    
    SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    a.Account_Type,
    a.Balance
FROM Customers c
INNER JOIN Accounts a
ON c.Customer_ID = a.Customer_ID; 

SELECT
    c.Customer_ID,
    c.Customer_Name,
    COUNT(t.Transaction_ID) AS Total_Transactions,
    SUM(t.Amount) AS Total_Transaction_Amount
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
INNER JOIN Transactions t
    ON a.Account_ID = t.Account_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name
ORDER BY Total_Transaction_Amount DESC; 

SELECT
    Transaction_Type,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount,
    AVG(Amount) AS Average_Amount
FROM Transactions
GROUP BY Transaction_Type
ORDER BY Total_Amount DESC;

SELECT
    c.City,
    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,
    COUNT(a.Account_ID) AS Total_Accounts,
    SUM(a.Balance) AS Total_Balance
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
GROUP BY c.City
ORDER BY Total_Balance DESC; 

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    SUM(a.Balance) AS Total_Balance
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.City
HAVING SUM(a.Balance) > 100000
ORDER BY Total_Balance DESC; 

SELECT
    Loan_Status,
    COUNT(*) AS Total_Loans,
    SUM(Loan_Amount) AS Total_Loan_Amount
FROM Loans
GROUP BY Loan_Status
ORDER BY Total_Loans DESC; 

SELECT
    c.Customer_ID,
    c.Customer_Name,
    SUM(a.Balance) AS Total_Balance
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
HAVING SUM(a.Balance) = (
    SELECT MAX(Customer_Balance)
    FROM (
        SELECT SUM(Balance) AS Customer_Balance
        FROM Accounts
        GROUP BY Customer_ID
    ) AS Balance_Table); 
    
    WITH Customer_Balances AS (
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        c.City,
        SUM(a.Balance) AS Total_Balance
    FROM Customers c
    INNER JOIN Accounts a
        ON c.Customer_ID = a.Customer_ID
    GROUP BY
        c.Customer_ID,
        c.Customer_Name,
        c.City
)
SELECT *
FROM Customer_Balances
WHERE Total_Balance > 100000
ORDER BY Total_Balance DESC; 

SELECT
    c.Customer_ID,
    c.Customer_Name,
    SUM(a.Balance) AS Total_Balance,
    RANK() OVER (
        ORDER BY SUM(a.Balance) DESC
    ) AS Customer_Rank
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name; 
    
    WITH Customer_Ranking AS (
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        SUM(a.Balance) AS Total_Balance,
        DENSE_RANK() OVER (
            ORDER BY SUM(a.Balance) DESC
        ) AS Customer_Rank
    FROM Customers c
    INNER JOIN Accounts a
        ON c.Customer_ID = a.Customer_ID
    GROUP BY c.Customer_ID, c.Customer_Name
)
SELECT *
FROM Customer_Ranking
WHERE Customer_Rank <= 5
ORDER BY Customer_Rank; 

SELECT
    MONTHNAME(Transaction_Date) AS Month_Name,
    MONTH(Transaction_Date) AS Month_Number,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM Transactions
GROUP BY
    MONTH(Transaction_Date),
    MONTHNAME(Transaction_Date)
ORDER BY Month_Number;  

SELECT
    t.Transaction_ID,
    c.Customer_Name,
    a.Account_ID,
    t.Transaction_Type,
    t.Amount,
    t.Transaction_Date
FROM Transactions t
INNER JOIN Accounts a
    ON t.Account_ID = a.Account_ID
INNER JOIN Customers c
    ON a.Customer_ID = c.Customer_ID
ORDER BY t.Amount DESC
LIMIT 5; 

SELECT
    c.Customer_ID,
    c.Customer_Name,
    COUNT(t.Transaction_ID) AS Total_Transactions,
    SUM(t.Amount) AS Total_Transaction_Amount
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
INNER JOIN Transactions t
    ON a.Account_ID = t.Account_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name
ORDER BY Total_Transactions DESC
LIMIT 10;  

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Accounts a
    INNER JOIN Transactions t
        ON a.Account_ID = t.Account_ID
    WHERE a.Customer_ID = c.Customer_ID); 
    
    SELECT
    c.Customer_Name,
    c.City,
    l.Loan_Type,
    l.Loan_Amount,
    l.Interest_Rate,
    l.Loan_Status
FROM Customers c
INNER JOIN Loans l
    ON c.Customer_ID = l.Customer_ID
WHERE l.Loan_Amount > 1000000
ORDER BY l.Loan_Amount DESC;

SELECT
    c.Customer_ID,
    c.Customer_Name,
    SUM(CASE
        WHEN t.Transaction_Type = 'Deposit'
        THEN t.Amount ELSE 0
    END) AS Total_Deposit,
    SUM(CASE
        WHEN t.Transaction_Type = 'Withdrawal'
        THEN t.Amount ELSE 0
    END) AS Total_Withdrawal
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
INNER JOIN Transactions t
    ON a.Account_ID = t.Account_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name
ORDER BY Total_Deposit DESC;    

SELECT
    c.Customer_ID,
    c.Customer_Name,
    SUM(CASE
        WHEN t.Transaction_Type = 'Deposit'
        THEN t.Amount
        WHEN t.Transaction_Type = 'Withdrawal'
        THEN -t.Amount
        ELSE 0
    END) AS Net_Transaction_Amount
FROM Customers c
INNER JOIN Accounts a
    ON c.Customer_ID = a.Customer_ID
INNER JOIN Transactions t
    ON a.Account_ID = t.Account_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name
ORDER BY Net_Transaction_Amount DESC; 

SELECT
    Account_Type,
    COUNT(*) AS Total_Accounts,
    SUM(Balance) AS Total_Balance,
    AVG(Balance) AS Average_Balance
FROM Accounts
GROUP BY Account_Type
ORDER BY Total_Balance DESC;

SELECT
    Loan_Type,
    COUNT(*) AS Total_Loans,
    SUM(Loan_Amount) AS Total_Loan_Amount,
    AVG(Interest_Rate) AS Average_Interest_Rate
FROM Loans
GROUP BY Loan_Type
ORDER BY Total_Loan_Amount DESC; 

    