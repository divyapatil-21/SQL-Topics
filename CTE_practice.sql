use testdb

SELECT name 
FROM sys.databases;

SELECT * 
FROM information_schema.tables 
WHERE table_type = 'BASE TABLE';

EXEC sp_tables;
                         -- ************************************--

-- Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Country VARCHAR(50)
);

INSERT INTO Customers (CustomerID, CustomerName, Country) VALUES
(1, 'Alice', 'USA'),
(2, 'Bob', 'Canada'),
(3, 'Charlie', 'USA'),
(4, 'Diana', 'UK'),
(5, 'Evan', 'USA'),
(6, 'Fiona', 'Germany'),
(7, 'George', 'France'),
(8, 'Hannah', 'USA'),
(9, 'Ian', 'India'),
(10, 'Julia', 'Australia');

-- Products
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);

INSERT INTO Products (ProductID, ProductName, Price) VALUES
(1, 'Laptop', 1200.00),
(2, 'Phone', 800.00),
(3, 'Tablet', 500.00),
(4, 'Monitor', 300.00),
(5, 'Keyboard', 50.00),
(6, 'Mouse', 30.00),
(7, 'Printer', 150.00),
(8, 'Desk', 200.00);

-- Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate) VALUES
(1, 1, '2024-01-05'),
(2, 2, '2024-01-12'),
(3, 1, '2024-03-05'),
(4, 3, '2024-04-10'),
(5, 4, '2024-02-20'),
(6, 5, '2024-03-15'),
(7, 5, '2024-04-01'),
(8, 6, '2024-04-05'),
(9, 7, '2024-01-22'),
(10, 8, '2024-04-11'),
(11, 1, '2024-04-15'),
(12, 8, '2024-03-25'),
(13, 3, '2024-04-20'),
(14, 9, '2024-02-10'),
(15, 5, '2024-04-22');

-- OrderItems
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderItems (OrderItemID, OrderID, ProductID, Quantity) VALUES
(1, 1, 1, 1),
(2, 1, 5, 2),
(3, 2, 2, 1),
(4, 3, 3, 1),
(5, 4, 1, 1),
(6, 5, 4, 1),
(7, 6, 2, 2),
(8, 7, 6, 3),
(9, 8, 5, 1),
(10, 9, 8, 1),
(11, 10, 7, 1),
(12, 11, 1, 2),
(13, 12, 2, 1),
(14, 13, 3, 2),
(15, 14, 4, 1),
(16, 15, 5, 4),
(17, 3, 6, 2),
(18, 7, 7, 1),
(19, 12, 5, 2),
(20, 13, 6, 1);


--Q1. Write a CTE to find customers from the "USA" and their order count.
with customers_orders as (
select customerid, customername, country 
from  customers 
where country= 'USA'
)
select  c.customername, c.country, count(o.orderid) as count_orders
from customers_orders as c
left join orders as o
on c.customerid= o.customerid 
group by  c.customername,  c.country

--Q2. Find all customers who have placed an order of more than 1000 using a subquery in the WHERE clause.
SELECT *
FROM  Customers as  C
WHERE C.CustomerID IN (
SELECT O.CustomerID FROM Orders as  O
INNER JOIN  OrderItems as OI  on  O.OrderID = OI.OrderID
INNER JOIN Products as P  ON OI.ProductID = P.ProductID
GROUP BY o.CustomerID, o.orderid
HAVING SUM(P.Price* quantity) > 1000
 );


--Q3.Use a subquery in the FROM clause to calculate the total amount spent by each customer.
select c.customerid, c.customername, t.total_amount
from customers as c join
(
select o.customerid, sum(p.price*oi.quantity) as total_amount
from orders as o
join orderitems as oi on  o.orderid=  oi.orderid
join products as p on  oi.productid=p.productid
group by o.customerid
) as t
on
   c.CustomerID = t.CustomerID
ORDER BY 
    t.total_amount DESC;




--Q4.Use a subquery in the SELECT clause to fetch the number of orders placed by each customer.
select c.customerid, c.customername,
(
select COUNT(*) from Orders as o
where c.customerid=o.customerid
)  as total_orders
from Customers as c

--Q5.Write a CTE to get all orders placed after '2024-03-01' and then find their total sum.
with recent_orders as(
select OrderID, CustomerID, orderdate from Orders as o
where OrderDate>'2024-03-01'
)
select ro.OrderID, ro.CustomerID, ro.orderdate, SUM(p.price*oi.quantity) as total_sum
from recent_orders as ro
join OrderItems as oi on ro.orderid=oi.OrderID
join Products as p on oi.productid=p.productid
group by ro.OrderID, ro.CustomerID, ro.orderdate; 

select * from orderitems
select * from products
select * from customers
select * from orders
--Q6.Write a CTE that finds each customer's first order date.
WITH RankedOrders AS (
    SELECT 
        OrderID,
        CustomerID,
        OrderDate,
        ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY OrderDate ASC) AS rn
    FROM Orders
)
SELECT 
    CustomerID, 
    OrderID AS FirstOrderID, 
    OrderDate AS FirstOrderDate
FROM RankedOrders
WHERE rn = 1;



--Q7.Write a CTE and inside it, join customers with their orders, and then select those who have total spending > 1500.

Q8.
Find customers who have never placed an order (using subquery with NOT EXISTS).


Q9.
Use a scalar subquery in the SELECT to add the Average Order Amount for each customer.

Q10.
Create a CTE to list orders along with the number of items per order.


Q11.
Write a recursive CTE to generate a sequence of dates between '2024-01-01' and '2024-01-10'.

Q12.
Write a CTE to calculate cumulative total sales per customer based on order date (running total).

Q13.
Use a subquery to find products that were never ordered.

Q14.
Use a subquery to find customers who have more than 2 orders.

Q15.
Create a CTE that ranks products by how many times they were ordered.

Q16.
Write a query using a CTE to find top 2 customers who spent the most.

Q17.
Use a CTE + subquery to find, for each product, the maximum quantity ordered in a single order.

Q18.
Find all orders where the ordered product price was greater than the average product price.

Q19.
Write a query where:

First CTE fetches customers and total orders.

Second CTE fetches customers and total amount spent.

Main query joins both CTEs.

Q20.
Find customers who ordered a Laptop using a subquery inside WHERE.


Q21.
Recursive CTE to find order dependency (Suppose orders that reference previous orders - can simulate).

Q22.
Write a CTE to calculate moving average of order amounts per customer based on order date.

Q23.
Find customers whose every order had an amount greater than 300 (using ALL in a subquery).

Q24.
Use EXISTS to find products that are included in at least one order.

Q25.
Find the customer(s) who placed the maximum total amount of orders (use subquery with aggregation).