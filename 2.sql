create database Into_SQL;
use intro_sql;
show tables;

create table employees
(
emp_name varchar(50),
emp_id int not null,
manager_name varchar(50),
division int,
PRIMARY KEY (emp_id)
);
select * from employees;

create table emp_new
(
firstname varchar(20),
lastname varchar(20),
title varchar(5),
age int,
salary int
);
show tables;
select * from emp_new;

ALTER table emp_new
ADD gender varchar(1);

drop table emp_new;
