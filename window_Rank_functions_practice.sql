 use TestDB

-- Create the EmployeesPerformance table
CREATE TABLE EmployeesPerformance (
    EmpID INT,
    EmpName VARCHAR(100),
    Department VARCHAR(50),
    Salary INT,
    JoiningDate DATE,
    PerformanceRating INT
);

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

INSERT INTO EmployeesPerformance VALUES
(11, 'Leo', 'Sales', 60000, '2020-03-01', 5)

**SQL Window Functions Practice Questions**

Dataset: EmployeesPerformance

--1. Rank employees based on Salary (highest salary = rank 1).
select empname, salary, 
rank() over(order by salary desc) as rank
from EmployeesPerformance 

--2. Dense Rank employees based on PerformanceRating (highest rating first).
select empname, PerformanceRating,
dense_rank() over(order  by PerformanceRating desc) as highest_rank
from EmployeesPerformance

--3. Assign Row Numbers to employees ordered by JoiningDate.
select empname,  JoiningDate,
row_number() over(order by  JoiningDate asc) as row_num
from  EmployeesPerformance

--4. Find the employee with the 2nd highest salary using RANK().
with c as(
select empname, salary,
rank() over( order by salary desc) as  high_salary
from  EmployeesPerformance
) 
select * from c where  high_salary =2

--5. Find the employee with the 2nd highest salary using DENSE_RANK().
with c as(
select empname, salary,
DENSE_RANK() over( order by salary desc) as  high_salary
from  EmployeesPerformance
) 
select * from c where  high_salary =2


select * from EmployeesPerformance
--6. Find the 2nd most recent joiner using ROW_NUMBER().
with c as(
select empname, joiningdate,
row_number() over( order by joiningdate desc ) as recent_joiner
from EmployeesPerformance
)
select * from c where  recent_joiner =2

--7. Rank employees within each Department based on Salary.
select empname, department, salary,
rank() over( partition by department order by salary) as Rank_emp
from EmployeesPerformance

--8. Row Number employees within each Department ordered by JoiningDate.
select empname, department, JoiningDate,
row_number() over( partition by department order by JoiningDate) as rn
from EmployeesPerformance

--9. Dense Rank employees within each Department based on PerformanceRating.
select empname, department, PerformanceRating,
dense_rank() over( partition by department order by PerformanceRating) as rn
from EmployeesPerformance

--10. Find all employees who have the same salary rank.
WITH RankedEmployees AS (
    SELECT empname, salary, RANK() OVER (ORDER BY salary DESC) AS salary_rank
    FROM EmployeesPerformance
)
SELECT e1.empname, e1.salary, e1.salary_rank
FROM RankedEmployees e1
JOIN RankedEmployees e2 
ON e1.salary_rank = e2.salary_rank
WHERE e1.empname <> e2.empname;

--11. Show each employee’s salary along with the next employee's salary (based on salary descending).
select empname,salary,
lead(salary) over(order by salary desc) as nex_emp_salary
from EmployeesPerformance

--12. Show each employee’s salary along with the previous employee’s salary.
select empname,salary,
lag(salary) over(order by salary desc) as nex_emp_salary
from EmployeesPerformance
--13. Find the salary difference between an employee and the next employee.
with C as (
select empname, salary,
lead(salary) over( order by salary) as next_emp
from EmployeesPerformance
)
select empname, salary, 
salary-next_emp as salary_diff
 from C ;

--14. Find the salary difference between an employee and the previous employee.
with C as (
select empname, salary,
lag(salary) over( order by salary) as next_emp
from EmployeesPerformance
)
select empname, salary, 
salary-next_emp as salary_diff
 from C ;

--15. For each department, show each employee and the next joining employee.
select empname, department, joiningdate,
lead(empname) over(partition by department order by joiningdate) as next_join_emp
from EmployeesPerformance

--16. Find who joined immediately before and after each employee.
select empname, department, joiningdate,
lag(empname) over(partition by department order by joiningdate ) as before_join_emp,
lead(empname) over(partition by department order by joiningdate ) as after_join_emp
from EmployeesPerformance

--17. Find employees whose salary increased compared to the previous employee (based on salary order).
with c as(
select empname, salary,
lag(salary) over(order by salary) as previous_salary
from EmployeesPerformance 
)
select * from c
where salary >previous_salary;

--18. Show employees with lower salaries than the next employee.
with c as(
select empname, salary,
lead(salary) over(order by salary ) as lower_salary
from EmployeesPerformance 
)
select * from c
where salary < lower_salary;

select * from EmployeesPerformance 

--19. Compare each employee's performance rating with the next employee.
select empname, performancerating,
lead(performancerating) over(order by performancerating ) as next_rating
from EmployeesPerformance 

--20. Find the employee whose salary is immediately higher than Bob's salary.
select top 1 empname, salary from EmployeesPerformance 
where salary>(select salary from EmployeesPerformance where EmpName='Bob')
order by Salary ;

with c as (
select empname, salary ,
LEAD(empname) over( order by salary desc) as nextname
from EmployeesPerformance 
)
select empname, salary, nextname from c
where   nextname='Bob'

--21. Find cumulative salary total ordered by salary descending.
select empname, salary,
SUM(salary) over(order by salary desc) as cumulative_salary
from EmployeesPerformance

--22. Find cumulative count of employees based on joining date.
select empname, joiningdate,
COUNT(joiningdate) over(order by joiningdate) as  cumulative_count
from EmployeesPerformance

--23. Calculate running average salary for all employees.*****************
select empname, department, salary,
AVG(salary) over(order by salary rows between 2 preceding and current row ) as average_salary
from EmployeesPerformance


--24. Find the maximum salary within each department.
with c as (
select  department, salary,
RANK() over(partition by department order by salary desc) as max_salary
from EmployeesPerformance
)
select distinct department, salary from C 
where max_salary=1


select *from EmployeesPerformance 
--25. Find the minimum performance rating within each department.
with c as (
select department, performancerating,
rank() over(partition by department order by performancerating) as min_rating
from EmployeesPerformance 
)
select department, performancerating
from c 
where min_rating=1

--26. Find average salary within each department.
with c as (
select department, salary,
avg(salary) over(partition by department order by salary) as avg_salary
from EmployeesPerformance 
)
select department, avg(salary) as final_avg_salary
from c
group by department

--27. Find the difference between each employee's salary and department average salary.
select empname, department, salary,
avg(salary) over(partition by department order by salary) as avg_salary,
salary - avg(salary) over(partition by department order by salary) as avg_salary_diff
from EmployeesPerformance

--28. Find total salary per department using window function.
select department, salary,
sum(salary) over(partition by department) as total_salary
from EmployeesPerformance

--29. Find the employee with the minimum joining date in each department.
with c as (
select empname, department, joiningdate,
rank() over(partition by department order by joiningdate) as rn
from EmployeesPerformance
)
 select empname, department, joiningdate
from c where rn=1
order by joiningdate;

--30. Find employees earning more than the average salary in their department.
select empname, department, salary
from ( select empname, department, salary,
avg(salary) over(partition by department) as avg_salary
from EmployeesPerformance
) as S
where salary> avg_salary


--31. Find row number of employees partitioned by Department and ordered by Salary descending.
 select empname, department, salary,
 row_number() over( partition by department order by salary desc) as rn
 from EmployeesPerformance


--32. Find the highest paid employee in each department.
with c as (
select empname, department, salary,
 RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
 from EmployeesPerformance
 )
 SELECT empname, department, salary
FROM c
WHERE salary_rank = 1;


--33. Find the second highest paid employee in each department.
with c as (
select empname, department, salary,
 RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
 from EmployeesPerformance
 )
 SELECT empname, department, salary
FROM c
WHERE salary_rank = 2;


--34. List employees who are the newest in their department.
with c as (
select  empname, department, joiningdate,
 RANK() OVER (PARTITION BY department ORDER BY joiningdate DESC) AS newest_emp
 from EmployeesPerformance
 )
 SELECT empname, department,joiningdate
FROM c
where newest_emp=1


--35. Find employees with the highest performance rating per department.
with c as (
select empname, department, performancerating,
 RANK() OVER (PARTITION BY department ORDER BY performancerating DESC) AS p_rank
 from EmployeesPerformance
 )
 SELECT empname, department, performancerating
FROM c
WHERE p_rank = 1;

--36. Find employees whose performance rating is lower than the department average.
with c as (
select empname, department, performancerating,
 AVG(performancerating) OVER (PARTITION BY department ) AS dept_avg
 from EmployeesPerformance
 )
 SELECT empname, department, performancerating
FROM c
WHERE performancerating< dept_avg;

--37. Find employees who have the same salary within their department.
WITH RankedEmployees AS (
    SELECT empname, salary,department, RANK() OVER (ORDER BY salary DESC) AS salary_rank
    FROM EmployeesPerformance
)
SELECT e1.empname, e1.salary, e1.salary_rank, e1.department
FROM RankedEmployees e1
JOIN RankedEmployees e2 
ON e1.salary_rank = e2.salary_rank and e1.department=e2.department
WHERE e1.empname <> e2.empname;


--38. Find how many employees joined before each employee in the same department.
select empname, department, joiningdate,
count(*) over(partition by department order by joiningdate rows between unbounded preceding and 1 preceding) as befor_join_emp
from  EmployeesPerformance


--39. Find difference in joining date between each employee and the next one in their department.
with C as (
select empname, joiningdate, department,
lead(joiningdate) over(partition by department order by joiningdate ) as next_joindate
from EmployeesPerformance
)
select empname, joiningdate, department ,
 datediff(day,joiningdate, next_joindate) as diff_joindate
 from C ;

--40. Rank employees across the company based on performance, break ties alphabetically by name.
select empname, performancerating,
RANK() over(order by performancerating desc, empname asc ) as rank
from EmployeesPerformance


--41. Find each employee’s salary compared to the maximum salary across all employees.
select empname, salary
from (
select empname, salary, max(salary) over( ) as max_salary
from EmployeesPerformance
) as s
where salary < max_salary
--42. Find employees who are the second most recent joiners in the company.
select empname, joiningdate, rn
from ( select empname, joiningdate,
RANK() over(order by joiningdate desc) as rn
from EmployeesPerformance
) as s
where rn= 2

--43. Find cumulative sum of performance ratings.
select empid, empname,PerformanceRating,
SUM(performancerating) over(order by empid) as cumulative_sum
from EmployeesPerformance

--44. Show the performance rating of the employee who joined just before each employee.
select  empname, performancerating, joiningdate,
LAG(performancerating) over(Order by joiningdate  ) as before_join
from EmployeesPerformance

select * from EmployeesPerformance
--45. Find employees who have better performance than the employee who joined just before them.
select empname, performancerating, joiningdate
from (
select empname, performancerating, joiningdate,
LAG(performancerating) over(order by joiningdate) as previous_performance
from EmployeesPerformance) as rank_emp
where performancerating > previous_performance ; 

--46. Find each employee’s rank in company tenure (JoiningDate ASC)., 
select empname, performancerating, joiningdate,
RANK() over(order by JoiningDate ASC) as tenure_rank
from EmployeesPerformance

--47. Find salary gap between an employee and the previous higher salary employee.
select empname, salary,
salary - LAG(salary) over(order by salary desc) as salary_gap
from EmployeesPerformance

--48. Show which employees are earning more than their previous colleague in the same department.
select empname, salary, department
from (
select empname, salary, department,
salary - LAG(salary) over(partition by department order by joiningdate) as salary_gap
from EmployeesPerformance ) as  subquery
where Salary_gap >0  ;

--49. Find employees who had the same joining year.
SELECT  YEAR(joiningdate) AS joining_year ,
      STRING_AGG(empname, ', ') AS employees
FROM EmployeesPerformance
GROUP BY YEAR(joiningdate)
ORDER BY joining_year;

--50. Compare each employee's salary with the average salary across the company (without group by).

SELECT empname, salary, 
       AVG(salary) OVER () AS avg_company_salary,
       salary - AVG(salary) OVER () AS salary_difference
FROM EmployeesPerformance;


