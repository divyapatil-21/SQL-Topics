/* concate() - string concatenation */
select * from customers;

select concat(customername, '-', country) as full_info
from customers

select lower(customername) as lower_case from customers;

--remove dash from phone numbers
select '123-456-789' as phone, replace('123-456-789', '-', '/') as clean_phone 

select 'report.txt' as old_filename, replace('report.txt', '.txt', '.csv') as new_filename

--len() trimming
select customername, len(customername) from customers

--left/right substring extraction 
select customername, left(trim(customername), 2) asfirst_2_char from customers


select customername, right(trim(customername), 2) asfirst_2_char from customers

select customername, 
SUBSTRING(trim(customername), 2, len(customername)) as trimmed_name
from customers

--nesting
select customername,
upper (lower(customername)) as nestedname
from customers

select orderid, orderdate, '2025-08-20' as hard_coded, getdate() as Today
from orders

select orderdate, 
datetrunc(year, orderdate) as year_dt,
datetrunc(day, orderdate) as year_dt,
datetrunc(minute, orderdate) as year_dt
from orders

--EOMONTH
select orderid, orderdate, EOMONTH(orderdate) as endOmonth
from orders

-- how many orders were placed each year
select year(orderdate) as order_year,
count(*) as total_orders 
from orders
group by year(orderdate);

select month(orderdate) as order_month,
count(*) as total_orders 
from orders
group by month(orderdate);

select * from orders

--replace during the montrrrh of february
select * from orders where month(orderdate)=2;

select orderid,
orderdate,
format(orderdate, 'MM-dd-yy') as USA_Format,
format(orderdate, 'dd-MM-yyyy') as EURO_Format,
format(orderdate, 'dd') as DD,
format(orderdate, 'ddd') as ddd,
format(orderdate, 'dddd') as dddd,
format(orderdate, 'MM') as mm,
format(orderdate, 'MMM') as mmm,
format(orderdate, 'MMM') as mmmm
from orders;

SELECT orderid, orderdate,
'Day'  +'  ' + format(orderdate, 'ddd MMM')  + '  '  +
'Q' + datename(quarter, orderdate) + '   ' +
format(orderdate, 'yyyy hh:mm:ss tt') as customer_format
from orders

select 
convert(int, '123') as [string to int converter],
convert(date, '2025-08-20') as [string to date converter],
orderdate,
convert(date, orderdate) as [datetime to date converter],
convert(varchar, orderdate, 32) as [USA std. style:32],
convert(varchar, orderdate, 34) as [EURO std. style:34]
from orders

--convert datatypes using cast
select 
cast('123' as int) as [string to int],
cast(123 as varchar) as [int to string],
cast('2025-08-20'as date) as [string to date],
orderdate,
cast('2025-08-20'as datetime2) as [string to datetime],
cast(orderdate as date) as [datetime to date]
from orders

-- perform date arithmatic on orderdate
select  orderdate,
dateadd(day, -10, orderdate) as Ten_day_before,
dateadd(month, 3, orderdate) as Three_months_later,
dateadd(year, 2, orderdate) as Two_years_later
from orders;

--calculate the age of employees
select orderid, orderdate, 
datediff(year, orderdate, getdate()) as age
from orders

--find the avg shipping duration  in days of each month
select 
month(orderdate) as ordermonth,
avg(datediff(day, orderdate, '2025-04-25')) as avg_ship
from orders
group by month(orderdate);
 

 select * from sales.customers

select 
customerid,
firstname, 
lastname,
firstname + ' '+ coalesce(lastname, '') as fullname,
score,
coalesce(score, 0) + 10 as score_with_bonus
from sales.customers

select customerid , firstname, lastname, country,
case
when country='Germany' then 'DE'
when country='USA' then 'US'
else 'n/a'
end as countryabbr2
from sales.customers

select customerid , firstname, lastname, country,
case
when country='Germany' then 'DE'
when country='USA' then 'US'
else 'n/a'
end as countryabbr,
case country
when   'Germany' then 'DE'
when  'USA' then 'US'
else 'n/a'
end as countryabbr1
from sales.customers








