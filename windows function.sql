use classicmodels;
show tables;
select * from `online sales data`;
create table `Unitsold UnitPrice` as
select SUM(`Unit Price`), `Units Sold` from `online sales data` group by `Units Sold`;

select * from `Unitsold UnitPrice`;
select a.`Units Sold`,a.*,SUM(`Unit Price`) over(partition by a.`Units Sold`) as total_Unit_Price 
from `online sales data` a;


row_number() ---> gives a sequiential integer to every row within its partition;

select row_number() over (order by `Unit Price`) as row_num,`Units Sold`,`Unit Price` from `online sales data`
order by `Unit Price`;


Rank() functions--> Ranking function;

use intro_sql;
create table demo(
var_a int);

INSERT INTO DEMO VALUES (101),(102),(103),(103),(104),(105),(106),(106);
select * from demo;
select var_a,
rank() over (order by var_a) as test_ranks from demo;


First_value() functions---> Returns the specific value of the specific expression with respect to 
first row in the window frame;


select * from customerchurn;
select max(TotalCharges) from customerchurn;

select customerID from customerchurn 
where TotalCharges = (select max(TotalCharges) from customerchurn);
select customerID from customerchurn order by TotalCharges desc limit 1;

select customerID,first_value(customerID) over (order by TotalCharges desc) as highest_totalcharges
from customerchurn;
select *,first_value(customerID) over (order by TotalCharges desc) as highest_totalcharges
from customerchurn;



use intro_sql;
create table sales(
sales_employee varchar(50) NOT NULL,
fiscal_year INT NOT NULL,
sales DECIMAL(14,2),
primary key(sales_employee,fiscal_year)
);
INSERT INTO sales(sales_employee,fiscal_year,sales)
VALUES('satya',2016,100),
      ('satya',2017,150),
      ('satya',2018,200),
      ('ravi',2016,150),
      ('ravi',2017,100),
      ('ravi',2018,200),
      ('shalini',2016,200),
      ('shalini',2017,150),
      ('shalini',2018,250);
      
select * from sales;

select sum(sales)
from sales;
select sum(sales),fiscal_year from sales group by fiscal_year;

select fiscal_year,sales_employee,sales,sum(sales) over (partition by fiscal_year) as total_sales
from sales;



create table employee_sales(
emp_id int,
employee varchar(50),
department varchar(50),
year int,
sales int
);

INSERT INTO employee_sales VALUES(1,'Arun','IT',2023,1000);
INSERT INTO employee_sales VALUES(2,'Binu','HR',2023,2000);
INSERT INTO employee_sales VALUES(3,'ciya','IT',2023,3000);
INSERT INTO employee_sales VALUES(4,'Arun','IT',2024,4000);
INSERT INTO employee_sales VALUES(5,'Binu','HR',2024,5000);
INSERT INTO employee_sales VALUES(6,'ciya','IT',2024,2000);
INSERT INTO employee_sales VALUES(7,'Deepa','HR',2024,3000);
INSERT INTO employee_sales VALUES(8,'Deepa','HR',2023,1000);

select * from employee_sales;

select *, sum(sales) over (partition by employee) as total_sales from employee_sales;
select *, sum(sales) over (partition by department) as total_sales from employee_sales;
select *, sum(sales) over (partition by year) as total_sales from employee_sales;

select *,rank() over (order by sales desc) as ranks from employee_sales;


select * from (select *,rank() over (partition by department order by sales desc) as rnk 
from employee_sales) as top where rnk=1;

select * from (select *,row_number() over (partition by department order by sales desc) as highest_selling 
from employee_sales) as top where highest_selling=1;

select *,dense_rank() over (order by sales desc) as ranks from employee_sales;

select * from(select *,dense_rank() over (partition by department order by sales desc) as rnk
from employee_sales) as top where rnk=2;
