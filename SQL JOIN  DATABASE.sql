create database MYSQL_JOINS;
USE MYSQL_JOINS;

CREATE TABLE CUSTOMERS(
CUSTOMER_ID INT,
CUSTOMER_NAME varchar(50),
CITY VARCHAR(50));

INSERT INTO CUSTOMERS
(CUSTOMER_ID,CUSTOMER_NAME,CITY)
values
(1,'John_smith','NewYork'),
(2,'Mary_Johnson','Chicago'),
(3,'Peter_Adams','Los_Angeles'),
(4,'Nancy_Miller','Houston'),
(5,'Robert_White','Miami');


CREATE TABLE ORDERS
(ORDER_ID varchar(50),
CUSTOMER_ID INT(50),
ORDER_DATE DATE,
AMOUNT INT(50));

insert into ORDERS
(ORDER_ID,CUSTOMER_ID,ORDER_DATE,AMOUNT)

VALUES
(101,'1','2024-10-01','250'),
(102,'2','2024-10-05','300'),
(103,'3','2024-10-07','150'),
(104,'4','2024-10-10','450'),
(105,'5','2024-10-12','400');

CREATE TABLE 
(PAYMENT_ID varchar(50),
CUSTOMER_ID INT (50),
PAYMENT_DATE DATE,
AMOUNT INT(50));

INSERT INTO PAYMENTS
(PAYMENT_ID,CUSTOMER_ID,PAYMENT_DATE,AMOUNT)

values
('P001',1,'2024-10-02','250'),
('P002',2,'2024-10-06','300'),
('P003',3,'2024-10-11','450'),
('P004','4','2024-10-15','200');


create table EMPLOYEES
(EmployeeID INT(50),EmployeeName varchar(50),ManagerID VARCHAR(50));

INSERT INTO EMPLOYEES
(EmployeeID,EmployeeName,ManagerID)

VALUES
(1,'Alex_Green','null'),
(2,'Brian_Lee','1'),
(3,'Carol_Ray','1'),
(4,'David_Kim','2'),
(5,'Eva Smith','2');



# Question 1.Retrieve all customers who have placed at least one order.

select distinct
   c.customer_name
   FROM customers  as c 
   join
   orders as o on c.customer_id = o.customer_id
   where o.customer_id = c.customer_id;


# Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.

select distinct c.customer_id,c.customer_name, o.order_id,  o.order_date, o.amount
FROM customers c 
LEFT JOIN orders o on c.customer_id = o.customer_id;


# Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknowncustomers

select distinct
Orders.Order_ID, Orders.Order_Date, 
Orders.Amount, Customers.Customer_ID, 
Customers.Customer_Name
FROM Orders
LEFT JOIN Customers ON Orders.Customer_ID = Customers.Customer_ID;

# Question 4. Display all customers and orders, whether matched or not.

select distinct *
FROM customers c 
LEFT JOIN orders o on c.customer_id = o.customer_id;


# Question 5. Find customers who have not placed any orders

SELECT C.customer_Name, C.customer_id
FROM customers AS C
LEFT JOIN
Orders AS O ON C.Customer_ID = O.Customer_ID
WHERE O.customer_ID IS NULL;


#  Question 6. Retrieve customers who made payments but did not place any orders.

SELECT distinct C.Customer_Name , P.amount AS Payment_made, O.order_ID
FROM customers C
LEFT JOIN Payments P ON C.Customer_ID = P.Customer_ID
LEFT JOIN orders AS O ON C.Customer_ID = O.Customer_ID
WHERE O.Customer_ID IS NULL and P.amount is not null;

# Question 7. Generate a list of all possible combinations between Customers and Orders.

SELECT 
C.Customer_Name, 
O.Order_ID
FROM Customers as C
CROSS JOIN Orders as O;


 # Question 8. Show all customers along with order and payment amounts in one table.

SELECT DISTINCT C.Customer_Name, O.order_ID, P.amount
FROM customers C
JOIN orders O ON C.Customer_ID = O.Customer_ID
JOIN payments P ON O.Customer_ID = P.Customer_ID;


# Question 9. Retrieve all customers who have both placed orders and made payments. 

SELECT DISTINCT C.Customer_Name
FROM customers C
JOIN orders O ON C.Customer_ID = O.Customer_ID
JOIN payments P ON O.Customer_ID = P.Customer_ID
WHERE O.order_ID IS NOT NULL
AND P.amount IS NOT NULL;