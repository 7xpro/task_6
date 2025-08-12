# task_6
scalar and correlated subqueries
This document demonstrates the usage of scalar functions and various types of subqueries in SQL with sample queries.
Tables used in examples:
    
    raw_customers
    
    raw_orders

1 - Scalar Functions
Scalar functions operate on individual values and return a single value per row.

UCASE (Uppercase Conversion)


    SELECT name, UCASE(name) 
    FROM raw_customers;
    
![scalar ucase](https://github.com/user-attachments/assets/0d0125fd-a2c0-438f-aed1-3bfb600e8730)

Converts all characters in name to uppercase.

LCASE (Lowercase Conversion)

    SELECT name, LCASE(name) 
    FROM raw_customers;
  

![scalar lcase](https://github.com/user-attachments/assets/7d85b834-ba70-453e-b1da-f80f60c1bac9)

Converts all characters in name to lowercase.

LENGTH (String Length)

    SELECT name, LENGTH(name) 
    FROM raw_customers;

![scalar len](https://github.com/user-attachments/assets/d4a71403-8969-4be1-95a1-89fee48c0c8e)
  
Returns the number of characters in name.

MID (Substring)

    SELECT name, MID(name, 1, 3) 
    FROM raw_customers;

![scalar mid](https://github.com/user-attachments/assets/05ca205e-cdd6-45e7-b1b6-793d8e7c315a)

Extracts a substring starting from position 1 with a length of 3.

ROUND (Numeric Rounding)
    
    SELECT amount, ROUND(amount, 1) 
    FROM raw_orders;

![scalar round](https://github.com/user-attachments/assets/c332c39d-24dd-41d4-96f7-926660fe7024)

Rounds the amount to 1 decimal place.

2 - Subqueries

<br>

2.1 - Correlated Subquery

    SELECT customer_id, name,
           (SELECT COUNT(*) 
            FROM raw_orders 
            WHERE raw_orders.customer_id = raw_customers.customer_id
           ) AS total_orders
    FROM raw_customers;

![correlated sub query](https://github.com/user-attachments/assets/f1237f20-ceca-4d14-8316-12f41f99bfa6)

Runs once per row in the outer query.

Returns the total number of orders for each customer.

2.2 - Scalar Subquery

    SELECT * 
    FROM raw_orders 
    WHERE amount = (SELECT MAX(amount) FROM raw_orders);

 ![SCALAR SUB QUERY](https://github.com/user-attachments/assets/e976d8bb-4e37-48c9-a4b5-d3733cc45f09)
   
Returns a single value (maximum order amount) and matches rows with that amount.

2.3 - Row Subquery
    
    SELECT * 
    FROM raw_orders 
    WHERE customer_id = (
        SELECT customer_id 
        FROM raw_customers 
        WHERE customer_id = 1
    );


   
Returns a single row and compares it with the outer query.

2.4 - Multi-Row Subquery with IN
    
    SELECT customer_id 
    FROM raw_orders 
    WHERE customer_id IN (SELECT customer_id FROM raw_customers);
![milti row](https://github.com/user-attachments/assets/24642ba8-1136-42fa-9acc-7ad69438fdcf)
Matches customers from raw_orders that exist in raw_customers.

2.5 - EXISTS Subquery

    SELECT customer_id, name 
    FROM raw_customers c 
    WHERE EXISTS (
        SELECT 1 
        FROM raw_orders o 
        WHERE o.customer_id = c.customer_id
    );

 ![SUBQUERY EXISTS](https://github.com/user-attachments/assets/482995bc-895d-4b49-9038-3bf091939576)
   
Returns customers who have at least one order in raw_orders.

📌 Summary Table
Function / Subquery Type	Purpose
UCASE -	Convert text to uppercase
LCASE -	Convert text to lowercase
LENGTH -	Get string length
MID -	Extract substring
ROUND -	Round numeric values
Correlated Subquery -	Run per row, references outer query
Scalar Subquery -	Return single value for entire query
Row Subquery -	Return single row for comparison
Multi-Row Subquery -	Return multiple rows for filtering
EXISTS -	Check if matching row exists
