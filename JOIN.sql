JOINS;

create database join_sql;
use join_sql;
show tables;
Customers: CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country
Orders:OrderID, CustomerID, EmployeeID, OrderDate, ShipperID;


create table customers
(
customerid int not null,
customername varchar(100),
contactname varchar(100),
address varchar(100),
city varchar(100),
postalcode varchar(10),
country varchar(20),
PRIMARY KEY (customerid)
);

create table orders
(
orderid int not null,
customerid int,
employeeid int,
orderdate datetime,
shipperid int,
PRIMARY KEY (orderid)
);

INSERT into customers values(1,'meharin','meharin','kerala','malappuram','985647','india');
INSERT into customers values(2,'rinsha','rinu','kochi','eranankulam','985753','india');
INSERT into customers values(3,'ramshi','ram','eranakulam','eranankulam','623748','iran');
INSERT into customers values(4,'hadiya','sinu','kerala','palakkad','356277','italy');
INSERT into customers values(5,'shibila','chinnu','manjeri','malappuram','356347','america');
INSERT into customers values(6,'rishana','sherin','aravankara','malappuram','637227','uae');
INSERT into customers values(7,'hana','mehabin','morayur','malappuram','758993','qatar');
INSERT into customers values(8,'jumana','febi','valanchery','malappuram','7583737','thailand');
INSERT into customers values(9,'mishab','chikku','morayur','malappuram','758843','japan');
INSERT into customers values(10,'jameela','pennu','pulikkal','malappuram','758292','china');


INSERT into orders values(1000,1,1,SYSDATE(),1234);
INSERT into orders values(1010,2,2,SYSDATE(),3456);
INSERT into orders values(1020,3,3,SYSDATE(),4567);
INSERT into orders values(1030,4,4,SYSDATE(),5678);
INSERT into orders values(1040,5,5,SYSDATE(),91011);





select * from customers;
select * from orders;
DELETE from orders;


select c.customerid, c.customername, c.country, o.orderid, o.orderdate from customers c LEFT JOIN orders o
ON c.customerid = o.customerid;

select c.customerid, c.customername, c.country, o.orderid, o.orderdate from customers c INNER JOIN orders o
ON c.customerid = o.customerid;

select c.customerid, c.customername, c.country, o.orderid, o.orderdate from customers c RIGHT JOIN orders o
ON c.customerid = o.customerid;

select c.customerid, c.customername, c.country, o.orderid, o.orderdate from customers c INNER JOIN orders o
ON c.customerid = o.customerid;

select c.customerid, c.customername, c.country, o.orderid, o.orderdate from customers c LEFT OUTER JOIN orders o
ON c.customerid = o.customerid;
UNION
select c.customerid, c.customername, c.country, o.orderid, o.orderdate from customers c RIGHT OUTER JOIN orders o
ON c.customerid = o.customerid

