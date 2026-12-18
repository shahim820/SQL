-- SECTION A
USE FOODEXPRESS_DB;
SHOW TABLES;
-- -- 1. Show the customer name, order ID and amount of every order
-- --    placed by a registered customer.
SELECT C.CUSTOMER_NAME,O.ORDER_ID,O.AMOUNT 
FROM CUSTOMERS C 
INNER JOIN ORDERS O 
ON C.CUSTOMER_ID=O.CUSTOMER_ID;

-- -- 2. Show the customer name, city and amount of every order above 500.
SELECT C.CUSTOMER_NAME, C.CITY,O.ORDER_ID,O.AMOUNT
FROM CUSTOMERS C 
INNER JOIN ORDERS O 
ON C.CUSTOMER_ID=O.CUSTOMER_ID
WHERE O.AMOUNT>'500';

-- -- 3. Show the restaurant name and amount of every order.\
SELECT R.RESTAURANT_NAME , O.ORDER_ID,O.AMOUNT
FROM RESTAURANTS R 
INNER JOIN ORDERS O 
ON R.RESTAURANT_ID = O.RESTAURANT_ID;

-- -- SECTION B
-- -- 4. Show all customers with their order IDs and amounts, including
-- --    customers who have never placed an order.
SELECT C.CUSTOMER_NAME , O.ORDER_ID,O.AMOUNT
FROM CUSTOMERS C 
LEFT JOIN ORDERS O 
ON C.CUSTOMER_ID = O.CUSTOMER_ID;

-- -- 5. Show the names of customers who have never placed an order.
 SELECT C.CUSTOMER_NAME , O.ORDER_ID,O.AMOUNT
FROM CUSTOMERS C 
LEFT JOIN ORDERS O 
ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE ORDER_ID IS NULL;
 
-- -- 6. Show all restaurants with the order IDs they received, including
-- --    restaurants that received no order.
SELECT R.RESTAURANT_NAME , O.ORDER_ID
FROM restaurants R 
LEFT JOIN ORDERS O 
ON R.RESTAURANT_ID = O.RESTAURANT_ID;

-- -- 7. Show the names of restaurants that have not received any order.
SELECT R.RESTAURANT_NAME , O.ORDER_ID
FROM restaurants R 
LEFT JOIN ORDERS O 
ON R.RESTAURANT_ID = O.RESTAURANT_ID
WHERE O.ORDER_ID IS NULL;

-- -- SECTION C
-- -- 8. Show every order with the customer's name, including orders
-- --    placed without a customer account. Write the customers table
-- --    first and the orders table second.
SELECT  C.CUSTOMER_NAME,O.ORDER_ID
FROM customers C 
RIGHT JOIN ORDERS O 
ON C.CUSTOMER_ID = O.CUSTOMER_ID;
-- --
-- -- 9. Show the order ID and amount of orders placed without a customer
-- --    account.
SELECT O.ORDER_ID , C.COUSTOMER_NAME, O.AMOUNT
FROM CUSTOMERS C 
RIGHT JOIN 


-- -- 10. Show the result of question 6 again, but write the orders table
-- --     first and the restaurants table second.


-- -- SECTION D
-- -- 11. Show each delivery partner's name with their supervisor's name.
-- --
-- -- 12. Show the same list, but also include the partner who has no
-- --     supervisor.
-- --
-- -- 13. Show the names of the delivery partners supervised by
-- --     Mohan Kumar.

-- -- SECTION E
-- -- 14. Show the name and city of all customers from the customers and
-- --     old_customers tables together, with each repeated person shown
-- --     only once.
-- --
-- -- 15. Show the same list again, but keep every row.
-- --
-- -- 16. Show all orders from the orders and old_orders tables together
-- --     in one list, keeping every row.

-- -- SECTION F
-- -- 17. Show each customer's name with the number of orders they placed,
-- --     including customers who placed none.
-- --
-- -- 18. Show each restaurant's name with the total amount of its orders,
-- --     only for restaurants whose total is above 2500.
SHOW TABLES;