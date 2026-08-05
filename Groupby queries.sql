Select * from employee_data 
from employee_data---1
---How many employee are here in each department?

IT-10
finance-12

Select count(*)
from employee_data

Select Distinct department
from employee_data

Select department, count(emp_id),joing_date ---3
from employee_data ---1
group by department ---2

Select department,count(*)
from employee_data ---1
Where city ='Hyderabad'
Group by department

---1.Every selected column should either be
---1.inside group by clause
              or
--2.use aggregate function 

--count
--sum
--avg
--min
--max
--I want to know highest salary of each department, keep in desc order

Select department ,max (salary) as max_salary
from employee_data
GROUP BY department 
ORDER BY max_salary DESC

---show me only departmart having more than 5 employees

Select department,count(emp_id)
From employee_data
Group BY department
HAVING count(emp_id)>6

---show me only department having more than 2 employee in hyderabad

Select department,count(*) as cnt---5
From employee_data---1
Where city ='Hyderabad'--2
Group by department---3
Having count (*)=1---4
Order by cnt---6




--Execution order
--from
--where
--Group by
--HAVING 
--Select
--Order by
--OFFSET
--LIMIT


Select department,count(emp_id) as cnt---4
From employee_data ---1
Where cnt>6--2
Group BY department---3

Select




---having
IT-6
FINACE-5
SALES-10
HR-12











