use intro_SQL;
show tables;
select * from `customer analysis`;
select `First Name`,`Last Name` from `customer analysis`;
select concat(`First Name`,'  ', `Last Name`) from `customer analysis`;
select concat(trim(`First Name`),'  ', (`Last Name`)) from `customer analysis`;

select substr("SQL Tutorial",5,3) as extractstring;
select substr("SQL Tutorial",5,8) as extractstring;
select substr("SQL Tutorial",7,6) as extractstring;

select character_length('hello');


select substr(`full_name`,3,3) as sub_fullname, full_name from `customer analysis`;
select full_name, upper(full_name), lower(full_name) from `customer analysis`;

select character_length(full_name), full_name from `customer analysis`;
select MID('hello',2,3);
select MID('hello',2,3), SUBSTR('hello',2,3);
select MID(full_name,2,3), SUBSTR(full_name,2,3) from `customer analysis`;
select trim(full_name), ceiling(character_length(trim(full_name))/2) from `customer analysis`;

