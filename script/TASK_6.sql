-- SCALAR

-- UCASE
select name,ucase(name) from raw_customers;

-- LCASE   
select name,lcase(name) from raw_customers;

-- len

select name,length(name) from raw_customers;

-- mid

select name ,mid(name,1,3) from raw_customers;

-- round 

select amount,round(amount,1) from raw_orders;

-- sub queries

-- correalated sub query
select customer_id ,name ,
(select count(*) from raw_orders 
where raw_orders.customer_id=raw_customers.customer_id
) as total_orders 
from raw_customers;


-- SCALAR SUB QUERY

SELECT * FROM RAW_ORDERS WHERE AMOUNT=(SELECT max(AMOUNT) FROM RAW_ORDERS);

-- ROW SUB QUERY

SELECT * FROM RAW_ORDERS WHERE CUSTOMER_ID =(SELECT CUSTOMER_ID FROM RAW_CUSTOMERS WHERE CUSTOMER_ID=1);

-- multi row subquery IN

select customer_id from raw_orders where customer_id in (select customer_id from raw_customers);

-- EXISTS EXISTS

SELECT CUSTOMER_ID ,NAME FROM RAW_CUSTOMERS C WHERE EXISTS (SELECT 1 FROM RAW_ORDERS O WHERE O.CUSTOMER_ID=C.CUSTOMER_ID);
