use intro_sql;
show tables;

select * from customerchurn;

create view female_customer as
select * from customerchurn where gender= 'Female';

CREATE DATABASE classicmodels;

use classicmodels;

select * from `online sales data`;
select * from details;

create view prod_com as
select a.`Product Category`, a.`Product Name`, a.`Total Revenue`, b.`paymentMode` from `online sales data` a INNER JOIN details b ON a.`Payment Method` = b.PaymentMode;

select * from prod_com;
