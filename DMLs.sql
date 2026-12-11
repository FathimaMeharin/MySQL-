use intro_sql;

DROP table empinfo;
create table empinfo
(
first_name varchar(20),
last_name varchar(20),
id int not null,
age int,
city varchar(20),
state varchar(20),
PRIMARY KEY (id)
);

INSERT into empinfo (first_name, last_name, id, age, city, state)
values ('john','jones',99980,45,'payson','arizona');

select * from empinfo;

INSERT into empinfo values('mary','jones',99982,25,'payson','arizona');
INSERT into empinfo values('eric','edwards',88232,32,'san diego','california');
INSERT into empinfo values('mary ann','edwards',88233,32,'phoenix','arizona');
INSERT into empinfo values('ginger','howell',98002,42,'cottonwood','arizona');
INSERT into empinfo values('sebastian','smith',92001,23,'gillabend','arizona');
INSERT into empinfo values('gus','gray',22322,35,'bagdad','arizona');
INSERT into empinfo values('mary ann','may',32326,52,'tucson','arizona');
DROP table new_emp;

create table new_emp
(
name varchar(20),
job varchar(20),
age int,
salary float
);
INSERT into new_emp values('Jonie Weber','Secretary',28,19500.00);
INSERT into new_emp values('Potsy Weber','Programmer',32,45300.00);
INSERT into new_emp values('Dirk Smith','Programmer ||',45,75020.00);
select * from new_emp;
select * from new_emp where salary >30000;
select name from new_emp where age <30;
select name, salary from new_emp where job like 'programmer%';
select * from new_emp where name like 'potsy%';
select * from new_emp where age >80;
select * from new_emp where name like '%ith';

update new_emp set job ='sr.programmer' where name ='Potsy Weber';
select * from new_emp where name ='Potsy Weber';
update new_emp set name='Weber Williams' where name ='Jonie Weber';
select * from new_emp where name ='Weber Williams';
update new_emp set age =age+1 where name ='Dirk Smith';
select * from new_emp where name ='Dirk Smith';
update new_emp set job = 'Assistant'  where job ='Secretary';
select * from new_emp;
update new_emp set salary = salary+3500  where salary <30000;
update new_emp set salary = salary+4500  where salary <33500;
update new_emp set salary = salary+4500  where salary >33500;
update new_emp set job = 'programmer III'  where job= 'programmer ||';
update new_emp set job = 'programmer II'  where job= 'programmer';

delete from new_emp where job ='Assistant'

