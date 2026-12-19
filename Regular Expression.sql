use intro_SQL;

show tables;
select * from customerchurn;
select * from customerchurn where PaymentMethod like 'E%';
select * from customerchurn where PaymentMethod REGEXP '^E' ;

select * from customerchurn where customerID like '%v%' or customerID like '%w%' or customerID like '%x%';
select count(*) from customerchurn where customerID like '%v%' or customerID like '%w%' or customerID like '%x%';

select * from customerchurn where customerID REGEXP '[vwx]';
select count(*) from customerchurn where customerID REGEXP '[vwx]';



select * from customerchurn where customerID like '%v%' or customerID like '%w%' or customerID like '%x%' or customerID like '%y%' or customerID like '%z%';
select count(*) from customerchurn where customerID like '%v%' or customerID like '%w%' or customerID like '%x%' or customerID like '%y%' or customerID like '%z%';

select * from customerchurn where customerID REGEXP '[v-z]';
select count(*) from customerchurn where customerID REGEXP '[v-z]';

