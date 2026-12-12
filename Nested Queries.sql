use intro_SQL;

1. Find the list of customers whose totalcharges > avg totalcharges of all customers;

select * from customerchurn;
select avg(totalcharges) from customerchurn;
select * from customerchurn where totalcharges > (select avg(totalcharges) from customerchurn);

2. Find the total count of customers whose totalcharges > totalcharges of 3655-SNQYZ;

select totalcharges from customerchurn where customerID = '3655-SNQYZ';
select count(*) from customerchurn where totalcharges > ANY(select totalcharges from customerchurn where customerID = '3655-SNQYZ');
select * from customerchurn where totalcharges > ANY(select totalcharges from customerchurn where customerID = '3655-SNQYZ');


3. Find the 2nd highest salaried person

select max(totalcharges) from customerchurn;
select * from customerchurn where totalcharges < (select max(totalcharges) from customerchurn);
select  max(totalcharges) from customerchurn where totalcharges < ((select max(totalcharges) from customerchurn));
select CustomerID from CustomerChurn where TotalCharges = (select MAX(TotalCharges) from CustomerChurn where TotalCharges < (select MAX(TotalCharges) from CustomerChurn));