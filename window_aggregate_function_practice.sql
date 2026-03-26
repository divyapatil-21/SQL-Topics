-- Create the EmployeesPerformance table
CREATE TABLE EmployeesPerformance (
    EmpID INT,
    EmpName VARCHAR(100),
    Department VARCHAR(50),
    Salary INT,
    JoiningDate DATE,
    PerformanceRating INT
);
use salesdb;
drop table sales_orders
-- Insert sample data
INSERT INTO EmployeesPerformance VALUES
(1, 'Alice', 'Sales', 60000, '2020-03-01', 5),
(2, 'Bob', 'Sales', 55000, '2021-07-15', 4),
(3, 'Charlie', 'HR', 50000, '2019-02-10', 3),
(4, 'Diana', 'HR', 52000, '2020-08-23', 5),
(5, 'Evan', 'IT', 70000, '2018-06-12', 2),
(6, 'Fiona', 'IT', 72000, '2019-11-30', 4),
(7, 'George', 'IT', 68000, '2021-04-18', 5),
(8, 'Hannah', 'Marketing', 48000, '2020-01-20', 3),
(9, 'Ian', 'Marketing', 50000, '2021-05-22', 4),
(10, 'Jane', 'Sales', 58000, '2019-12-01', 3);


--TASK 1: Calculate the Total Sales Across All Orders
select sum(sales) over() as total_sales from sales.orders

--TASK 2: Calculate the Total Sales for Each Product
select productid, sum(sales) over(partition by productid) as Total_sales from sales.orders

--TASK 3: Find the total sales across all orders, additionally providing details such as OrderID and OrderDate
select orderid, orderdate, sum(sales) over() as total_sales from sales.orders

--TASK 4: Find the total sales across all orders and for each product, additionally providing details such as OrderID and OrderDate
select orderid, orderdate, sum(sales) over()as total_order ,sum(sales) over(partition by productid) as total_each_order from sales.orders

/*TASK 5: Find the total sales across all orders, for each product, and
      for each combination of product and order status, 
      additionally providing details such as OrderID and OrderDate*/
select orderid, sum(sales) over() as total_order, sum(sales) over(partition by productid, orderstatus) as total_each_order, orderdate, orderstatus from sales.orders
 
 
select * from sales.orders
--TASK 6: Rank each order by Sales from highest to lowest
  select sales, rank() over(order by sales desc ) as  rank from sales.orders

--TASK 7: Calculate Total Sales by Order Status for current and next two orders
select sales, sum(sales) over(order by orderstatus  rows between current row and  2 following ) as rolling_total , orderstatus from sales.orders

--TASK 8: Calculate Total Sales by Order Status for current and previous two orders
select sales, sum(sales) over(partition by orderstatus order by orderid rows between 2  preceding and current row ) as running_total, orderstatus from sales.orders

--TASK 9: Calculate Total Sales by Order Status from previous two orders only
select orderstatus, sales, 
sum(sales) over(partition by orderstatus order by orderid rows between 2 preceding and  1 preceding) as running_total from sales.orders

--TASK 10: Calculate cumulative Total Sales by Order Status up to the current order
select orderid, orderstatus, sales, sum(sales) over(partition by orderstatus order by orderid rows between unbounded preceding and current row) as total_orders from sales.orders

--TASK 11: Calculate cumulative Total Sales by Order Status from the start to the current row
select orderstatus, sales, sum(sales) over(partition by orderstatus order by orderid rows between unbounded preceding and current row) as total_orders from sales.orders

--TASK 12: Rank customers by their total sales
select customerid, sum(sales) as total_orders ,  rank() over( order by sum(sales) desc ) as total_sales from sales.orders group by customerid

--------------------------------------------------------------------------------------------------
select * from sales.orders

--TASK 1: Find the Total Number of Orders and the Total Number of Orders for Each Customer
select  orderid, count(*) over() as total_ordes, customerid, count(customerid) over(partition by customerid) as total_customers from sales.orders 

--TASK 2: Find the Total Number of Customers, the Total Number of Scores for Customers, and the Total Number of Countries
select count(customerid) as total_customers, count(score) as total_scores,count(country) as total_country from sales.customers

--TASK 3: Check whether the table 'OrdersArchive' contains any duplicate rows

--TASK 4: Find the Total Sales Across All Orders and the Total Sales for Each Product
select orderid, sum(sales) over()as total_order, sales, sum(sales) over(partition by  productid)  as  total_product from sales.orders

--TASK 5: Find the Percentage Contribution of Each Product's Sales to the Total Sales

--TASK 6: Find the Average Sales Across All Orders and the Average Sales for Each Product
select orderid, avg(sales) over()as total_order, sales, avg(sales) over(partition by  productid)  as  total_product from sales.orders

select * from sales.customers
--TASK 7: Find the Average Scores of Customers
select avg(coalesce(score, 0)) over() from sales.customers

--TASK 8: Find all orders where Sales exceed the average Sales across all orders
select orderid, sales
from (
select orderid, sales, avg(sales) over() as average_sales from sales.orders) as sub
where sales > average_sales;

select * from sales.orders

--TASK 9: Find the Highest and Lowest Sales across all orders
select sales, max(sales) over() as max_sales, min(sales) over() as min_sales from sales.orders


--TASK 10: Find the Lowest Sales across all orders and by Product
select distinct productid, min(sales) over() as min_orders, min(sales) over(partition by productid) as byproduct from sales.orders 
select * from sales.employees

--TASK 11: Show the employees who have the highest salaries
select employeeid , max(salary) over() as max_salary  from sales.employees

--TASK 12: Find the deviation of each Sale from the minimum and maximum Sales
select  orderid, sales,
MIN(sales) over() as min_sales,
sales-MIN(sales) over() as Deviation_min_sales,
MAX(sales) over() as max_sales,
MAX(sales) over() - sales as Deviation_max_sales 
from sales.orders;

--TASK 13: Calculate the moving average of Sales for each Product over time
select productid, sales, orderdate, avg(sales) over(partition by productid order by orderdate rows between 2 preceding and current row) as moving_avrage from sales.orders ;

--TASK 14: Calculate the moving average of Sales for each Product over time, including only the next order
select productid, sales, orderdate, avg(sales) over(partition by productid order by orderdate rows between  current row and 1 following) as moving_avrage from sales.orders ;
