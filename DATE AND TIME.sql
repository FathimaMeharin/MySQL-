use intro_SQL;
show tables;
select * from `customer analysis`;

select order_date,
STR_TO_DATE(order_date, '%d/%m/%Y') AS converted_date,
DATEDIFF(
    CURDATE(),
    STR_TO_DATE(order_date, '%d/%m/%Y')
) AS days_difference
FROM `customer analysis`;

SELECT order_date,
    STR_TO_DATE(order_date, '%d/%m/%Y') AS converted_date,
    DATE_FORMAT( STR_TO_DATE(order_date, '%d/%m/%Y'),'%Y') AS year FROM `customer analysis`;
    
SELECT order_date,
    STR_TO_DATE(order_date, '%d/%m/%Y') AS converted_date,
    DAY( STR_TO_DATE(order_date, '%d/%m/%Y')) AS DAY FROM `customer analysis`;
    
SELECT order_date,
    STR_TO_DATE(order_date, '%d/%m/%Y') AS converted_date,
    MONTH( STR_TO_DATE(order_date, '%d/%m/%Y')) AS MONTH FROM `customer analysis`;
    
SELECT order_date,
    STR_TO_DATE(order_date, '%d/%m/%Y') AS converted_date,
    YEAR( STR_TO_DATE(order_date, '%d/%m/%Y')) AS YEAR FROM `customer analysis`;
    
        
SELECT order_date,
    STR_TO_DATE(order_date, '%d/%m/%Y') AS converted_date,
    QUARTER( STR_TO_DATE(order_date, '%d/%m/%Y')) AS QUARTER FROM `customer analysis`;
    
select ADDDATE('2003-9-2', INTERVAL 10 DAY);
select ADDDATE('2003-9-2', INTERVAL 10 YEAR);
select ADDDATE('2003-9-2', INTERVAL 10 QUARTER);

select SUBDATE('2003-9-2', INTERVAL 10 DAY);
select SUBDATE('2003-9-2', INTERVAL 10 YEAR);
select SUBDATE('2003-9-2', INTERVAL 10 QUARTER);

select ADDDATE('2003-9-2', INTERVAL -2 DAY), SUBDATE('2003-9-2', INTERVAL 2 DAY)




