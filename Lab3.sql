--display data for all offices
SELECT
    OFFICECODE,
    CITY,
    STATE,
    COUNTRY,
    PHONE
FROM DBS211_OFFICES;

--display employee info for employees with an office code of 1, sorted by employeenumber    
SELECT
    EMPLOYEENUMBER,
    FIRSTNAME,
    LASTNAME,
    EXTENSION
FROM DBS211_EMPLOYEES
WHERE OFFICECODE=1
ORDER BY EMPLOYEENUMBER;

--display customer info for customers in Paris, sorted by customernumber
SELECT
    CUSTOMERNUMBER,
    CUSTOMERNAME,
    CONTACTFIRSTNAME,
    CONTACTLASTNAME,
    PHONE
FROM DBS211_CUSTOMERS
WHERE LOWER(CITY) IN ('paris');

--same query, but formatted column headings
SELECT
    CUSTOMERNUMBER AS "Customer Number",
    CUSTOMERNAME AS "Customer Name",
    CONTACTLASTNAME || ', ' || CONTACTFIRSTNAME AS "Contact Name",
    PHONE AS "Phone Number"
FROM DBS211_CUSTOMERS
WHERE LOWER(COUNTRY) IN ('canada')
ORDER BY CUSTOMERNAME;

--display customer numbers for customers who have made payments
SELECT
    DISTINCT CUSTOMERNUMBER
FROM DBS211_PAYMENTS
ORDER BY CUSTOMERNUMBER;

--display payment info for payments not in the range of 1500 and 120,000
SELECT
    CUSTOMERNUMBER,
    CHECKNUMBER,
    AMOUNT
FROM DBS211_PAYMENTS
WHERE AMOUNT NOT BETWEEN 1500 AND 120000;

--display cancelled orders ordered by order date
SELECT
    ORDERNUMBER,
    TO_CHAR(ORDERDATE, 'DD-MON-YY') AS "ORDER DATE",
    STATUS,
    CUSTOMERNUMBER
FROM DBS211_ORDERS
WHERE STATUS IN('Cancelled')
ORDER BY ORDERDATE;

--Display product info as well as MSRP, markup and markup percentage
SELECT
    PRODUCTCODE,
    PRODUCTNAME,
    BUYPRICE,
    MSRP,
    MSRP - BUYPRICE AS "MARKUP",
    TRUNC(100 * (MSRP - BUYPRICE) / BUYPRICE, 1) AS "PERCMARKUP"
FROM DBS211_PRODUCTS
WHERE 100 * (MSRP - BUYPRICE) / BUYPRICE > 140
ORDER BY PERCMARKUP;

--Displplay products with 'co' in their name, ordered by quantity in stock
SELECT
    PRODUCTCODE,
    PRODUCTNAME,
    QUANTITYINSTOCK
FROM DBS211_PRODUCTS
WHERE LOWER(PRODUCTNAME) LIKE '%co%'
ORDER BY QUANTITYINSTOCK;

--Display customer info for customers whose contact's first name starts with s and contains an e
SELECT
    CUSTOMERNUMBER,
    CONTACTFIRSTNAME,
    CONTACTLASTNAME
FROM DBS211_CUSTOMERS
WHERE LOWER(CONTACTFIRSTNAME) LIKE 's%e%'
ORDER BY CUSTOMERNUMBER;