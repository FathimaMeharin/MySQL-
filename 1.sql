select * from Students;
INSERT into Students values(1,'meharin',23,'F','Kochi');
INSERT into Students values(2,'',24,'M','Kannur');
ALTER TABLE Students MODIFY student_name VARCHAR(50) NOT NULL;
INSERT into Students values(4,null,22,'M','Kannur');
select * from dep;
create table dep
(
depid int not null,
depname varchar(25),
depadd varchar(100),
PRIMARY KEY (depid)
);
DROP TABLE dep;
create table emp
(
empid int,
empname varchar(50),
depadd varchar(255),
depid int,
PRIMARY KEY (empid),
FOREIGN KEY (depid) REFERENCES dep(depid)
);
select * from emp;
