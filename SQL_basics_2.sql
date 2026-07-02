Select current_database()
---Creating orders tabl
CREATE TABLE orders (
    order_id INT,
	customer_name VARCHAR(50),
	product_name VARCHAR(50),
	quatity INT,
	price DECIMAL(10,2),
	city VARCHAR(30)
);

INSERT INTO orders values
(1,'Ravi','Rice bag',2,1200.50, 'Hyderabad'),
(2,'Sita','Milk',5,20.00,'Vijayawada'),
(3,'Arjun','Oil',1,250.00, 'Guntur'),
(4,'Priya','Sugar',3,45.00, 'Hyderabad'),
(5,'Kiran','Soap',10,25.50,'Vizag');


---See all the customers

Select *
from orders

---see only important coloumns-name,city/ if i want to limit coloumns
Select customer_name, city
from orders

---I limit the rows, find customers who are present in hyd/ I want to filter out rows where city is hyd

Select *
from orders
Where <condition>

Select *
from orders
Where city ='hyderad'
AND
product_name='Rice Bag'

---where means-filter only match rows
---find product having price greater than 100
Select *
from orders
where price>100


---see the highest priced products first
---ORDER BY

Select product_name,price
from orders
ORDER BY price

---count the orders
Select count(*) as no_of_orders
from orders


---Calculate total amount of all products sold

Select SUM(price+ quantity) as total_sum
from orders

Select SUM (product_name) as total_sum
from orders
---Numerical methods:
---SUM
---AVG
---MAX

---get product which is max price
Select Max(price)
from orders

Select MIN(price)
from orders


---just first 2 rows
---limit
Select * 
from orders
LIMIT 3

---last 2 rows
Select * 
from orders
OFFSET 2

no of rows -100
I want first 20 rows----->limit 20
I want first 80 rows----->offset20
I want last 20 rows------>offset80
I want rows from 20 to 40---limit 40 offset 20
I want orders order id 3---->
Skip first 2 orders than show next 2 orders---->


Select * 
from orders
limit 1
offset 3

100 -80rows 40 rows
--- I want to know from which cities my customers belongs to
---Distinct
Select DISTINCT city
from orders

---IN operator

Select *
from orders
where city IN('Hyderad' ,'vizag')


---Between
---find orders where price is between 30 and 300

Select *
from orders
where price between  30 and 300

----LIKE 
--Supoose I want to get customer name staring with R
Select *
from orders
where customer_name  NOT LIKE 'R%'

Select *
from orders
where customer_name NOT LIKE '%n'


Select *
from orders
where customer_name NOT LIKE '%i'

---NOT IN
Select *
from orders
where city  NOT IN ('Hyderad' ,'vizag')


Select MAX (price)
from orders

Select product_name, price
from orders
where price=(Select MAX(price)
from orders)






