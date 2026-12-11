use intro_sql;
show tables;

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
select * from empinfo;

INSERT into empinfo values('john','jones',99980,45,'payson','arizona');
INSERT into empinfo values('mary','jones',99982,25,'payson','arizona');
INSERT into empinfo values('eric','edwards',88232,32,'san diego','california');
INSERT into empinfo values('mary ann','edwards',88233,32,'phoenix','arizona');
INSERT into empinfo values('ginger','howell',98002,42,'cottonwood','arizona');
INSERT into empinfo values('sebastian','smith',92001,23,'gillabend','arizona');
INSERT into empinfo values('gus','gray',22322,35,'bagdad','arizona');
INSERT into empinfo values('mary ann','may',32326,52,'tucson','arizona');

select first_name, last_name from empinfo;
select * from empinfo;
select count(id) from empinfo;
select count(*) as Record_Count from empinfo;
select * from empinfo where age >30;
select * from empinfo where age >30 and age<50;
select * from empinfo where first_name like 'e%';
select * from empinfo where first_name like 'm%';
select * from empinfo where age=42 or age=32;
select * from empinfo where age in (42,32);
select * from empinfo where state like '%f%';
select * from empinfo where first_name like 'er%';
select * from empinfo where first_name ='eric' and id=88232 ;


