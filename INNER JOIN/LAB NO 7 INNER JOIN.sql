SELECT e.extension, o.phone
FROM employees e
INNER JOIN offices o
ON e.officeCode = o.officeCode;

SELECT c.customerName, c.addressLine1
FROM customers c
INNER JOIN payments p
ON c.customerNumber = p.customerNumber
WHERE p.amount > 30000;

select p.productCode,p.productName
from products p
inner join orderdetails o
on p.productCode=o.productCode
where o.quantityOrdered<50; 

SELECT e.firstName, e.lastName, e.jobTitle
FROM employees e
INNER JOIN offices o
ON e.officeCode = o.officeCode
WHERE o.city = 'Sydney';

SELECT c.customerName
FROM customers c
INNER JOIN payments p
ON c.customerNumber = p.customerNumber
WHERE p.amount BETWEEN 60000 AND 70000;

SELECT e.firstName, e.lastName
FROM employees e
INNER JOIN offices o
ON e.officeCode = o.officeCode
WHERE o.city LIKE 'S%';

SELECT e.*
FROM employees e
INNER JOIN offices o
ON e.officeCode = o.officeCode
WHERE o.country = 'Japan'; 

SELECT c.customerName, o.status, o.comments
FROM customers c
INNER JOIN orders o
ON c.customerNumber = o.customerNumber
WHERE YEAR(o.shippedDate) = 2003; 

SELECT productDescription
FROM products
WHERE productName LIKE '%Harley%';

SELECT DISTINCT o.orderNumber
FROM customers c
INNER JOIN orders o
ON c.customerNumber = o.customerNumber
INNER JOIN orderdetails od
ON o.orderNumber = od.orderNumber
WHERE c.contactFirstName LIKE 'A%'
AND od.quantityOrdered > 50;