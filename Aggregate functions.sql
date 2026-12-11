use intro_SQL;
show tables;
select * from customerchurn;

select gender, count(*) from customerchurn
group by gender;
select contract, count(*) from customerchurn
group by contract;
select partner, count(*) from customerchurn
group by partner;
select contract, gender, count(*) from customerchurn
group by contract, gender order by contract asc;
select partner,gender, count(*) from customerchurn
group by partner, gender order by partner asc;

select count(*) from customerchurn;
select count(customerID) from customerchurn where gender= 'Female';
select count(customerID) from customerchurn where gender= 'Male';

select sum(totalcharges) from customerchurn;
select round(sum(totalcharges),2) from customerchurn;

select min(totalcharges) from customerchurn;
select max(totalcharges) from customerchurn;

select round(avg(totalcharges),2) from customerchurn;
