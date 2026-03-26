CREATE DATABASE  Practice;
GO

USE Practice;
GO

-- Employee table for STRING_SPLIT and CROSS APPLY
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Skills VARCHAR(200) -- e.g. 'SQL,Python,Excel'
);

-- Customers and Orders table for SUBSTRING, CHARINDEX, etc.
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderAmount VARCHAR(20), -- stored as text on purpose
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Sample Data
INSERT INTO Employees VALUES
(1, 'Divya', 'SQL,Python,Excel'),
(2, 'Aman', 'Power BI,Excel'),
(3, 'Ravi', 'SQL,Java,Python');

INSERT INTO Customers VALUES
(1, 'Divya', 'divya123@gmail.com'),
(2, 'Aman', 'aman_567@yahoo.com');

INSERT INTO Orders VALUES
(101, 1, '500'),
(102, 1, 'abc'),  -- invalid
(103, 2, '750');

use practice
select * from Customers
select * from Employees
select * from Orders

-- CHARINDEX –

--Show the position of @ in each customer’s email address.
select customerid, email, charindex('@', email) as at_position from customers

--Find customers whose email has a dot . before the @ symbol.
select customerid, customername, email, charindex('.', email) as position from customers

--Extract the username part (everything before @) from the email.
select customername, email,  substring(email, 1, charindex('@', email)-1) as username from customers


--Find all customers whose email contains the word "gmail".
select * from customers where charindex('gmail', email) >0

--Extract the domain part (everything after @) from the email.
select email, substring(email, charindex('@', email)+1, len(email)) as domain from customers

--PATINDEX – 5 Practice Questions
--Find all customers whose email contains at least one digit (0–9).
select * from  customers where patindex('%[0-9]%', email)>0

--Find customers whose email contains an underscore _.
select  * from customers where patindex('%[_]%', email)>0

--Find the position of the first special character in each email
select email,   patindex('%[^a-zA-Z0-9@.]%', email) as special_character  from customers

--List customers whose email starts with the letter 'a'.
select * from customers where patindex('a%', email)>0
--Find emails that end with .com.
select * from customers where patindex('%.com', email)>0



select * from Customers
select * from Employees
select * from Orders
-- STRING_SPLIT – 5 Practice Questions
--Display each employee’s skills in separate rows using STRING_SPLIT.
select empid, empname, value as skill from employees  cross apply string_split(skills,',')

--Count how many skills each employee has.
select empid, count(value) as count_skill from employees cross apply string_split(skills,',') group by empid

--Find all employees who have "Excel" as one of their skills.
select distinct empid, empname, value as skill from employees cross apply string_split(skills, ',') where value='excel'

--Show each employee’s name with each skill in a separate row.
select empname, value as skill from employees cross apply string_split(skills, ',') as separate_skill

--Find which skill appears the most times (i.e., most commonly used skill).
select value as skill, count(*) as total from employees cross apply string_split(skills,',') group by value

--TRY_CAST – 5 Practice Questions
--Convert the OrderAmount column to INT safely using TRY_CAST.
select orderid , try_cast(orderamount as int) as amount from orders 

--Show only the orders where OrderAmount is a valid number.
select * from orders where try_cast(orderamount as int) is not null;

--Show only the orders where OrderAmount is not a number (invalid).
select *  from orders where try_cast(orderamount as int) is null

--Add 100 to the order amount (only if it’s a valid number).
select orderid,orderamount,   try_cast(orderamount as int)+100  as add_amount from orders

--Convert OrderAmount to FLOAT for all orders using TRY_CAST.
select orderid, try_cast(orderamount as float) as amount from orders

--SUBSTRING – 5 Practice Questions
--Show the first 3 characters of each employee’s name.
select empname, substring(empname, 1, 3) as shortname from employees

--Extract the domain name from each customer’s email.
select email, substring(email, charindex('@', email)+1, len(email)) as domain from customers

--From the string 'abcdefghij', show the middle 4 characters.
select substring( 'abcdefghij',4, 4)

select * from employees
--Show the first letter of each skill from the employee table.
select empid, value as skill , substring(value,1, 1)  as firstchar  from employees cross apply string_split(skills, ',') 

--Extract the TLD (e.g., .com, .org) from the email addresses.
select email, substring(email, len(email)-3, 4) as TLD  FROM CUSTOMERS

--CROSS APPLY – 5 Practice Questions
--Split each employee’s skills into separate rows using CROSS APPLY + STRING_SPLIT.
select empname, value as skill from employees cross apply string_split(skills, ',')

--Show the length of each skill using LEN() function.
select empid, empname, value as skill, LEN(value) as skill_length from Employees cross apply string_split(Skills, ',')

--For each customer, show their latest order using CROSS APPLY.
select c.customername, o.orderid , o.OrderAmount from Customers as c
cross apply(
select top 1 * from Orders as o where o.CustomerID=c.customerid
order by o.OrderID desc
) as o;

--Extract the username part of the email using CROSS APPLY.
select c.email, c.CustomerName, E.username  from customers as c
cross apply(
select SUBSTRING(email,1, CHARINDEX('@', email)-1) as username
) as e

select * from orders
--For each order, display whether the OrderAmount is "Valid" or "Invalid".
select orderid,
case 
when TRY_CAST(Orderamount AS int) is not null  then 'valid' else 'invalid'
end as status
from orders