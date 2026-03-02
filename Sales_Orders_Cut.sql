Create database Myproject;
CREATE TABLE salespeople (
    snum INT PRIMARY KEY,
    sname VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    comm DECIMAL(10,2) 
);
INSERT INTO salespeople (snum, sname, city, comm) VALUES
(1001, 'Peel', 'London', 0.12),
(1002, 'Serres', 'San Jose', 0.13),
(1003, 'Axelrod', 'New York', 0.10),
(1004, 'Motika', 'London', 0.11),
(1007, 'Rafkin', 'Barcelona', 0.15)
;
select * from salespeople;
drop table salespeople;
CREATE TABLE Customers (
    cnum INT PRIMARY KEY,
    cname VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    rating int,
    snum int ,
    foreign key(snum) references salespeople(snum)
);
INSERT INTO customers VALUES
(2001, 'Hoffman', 'London', 100, 1001),
(2002, 'Giovanne', 'Rome', 200, 1003),
(2003, 'Liu', 'San Jose', 300, 1002),
(2004, 'Grass', 'Berlin', 100, 1002),
(2006, 'Clemens', 'London', 300, 1007),
(2007, 'Pereira', 'Rome', 100, 1004),
(2008, 'James', 'London', 200, 1007)
;
select * from customers;
drop table customers;
CREATE TABLE Orders (
    onum INT PRIMARY KEY,
    amt decimal(10,2),
    odate date,
    cnum int,
    snum int ,
    foreign key(snum) references salespeople(snum),
    foreign key(cnum) references customers(cnum)
);
insert into orders values 
(3001, 18.69, "1994-10-03" , 2008 , 1007),
(3002, 1900.10, "1994-10-03" , 2007, 1004),
(3003, 767.19, "1994-10-03", 2001,1001),
(3005, 5160.45, "1994-10-03", 2003, 1002),
(3006, 1098.16, "1994-10-04", 2008, 1007),
(3007, 75.75, "1994-10-05", 2004, 1002),
(3008, 4723.00,"1994-10-05", 2006, 1001),
(3009, 1713.23, "1994-10-04", 2002,1003),
(3010, 1309.95, "1994-10-06", 2004, 1002),
(3011, 9891.88, "1994-10-06", 2006, 1001);
select * from orders;
drop table orders;
/* Q4-Write a query to match the salespeople to the customers according to the city they are living. */
select s. sname as "Salesperson", c.cname as "Customer", s.city as "City"
from salespeople s
join customers c on s.city = c.city;

/*Q5 - Write a query to select the names of customers and the salespersons who are providing service to them.*/
select cname, sname
from customers
join Salespeople on customers.snum = salespeople.snum;

/*Q6 - Write a query to find out all orders by customers not located in the same cities as that of their salespeople */    
SELECT 
    o.onum AS "Order No", 
    c.cname AS "Customer", 
    s.sname AS "Salesperson", 
    c.city AS "Cust City", 
    s.city AS "Sales City"
FROM orders o
JOIN customers c ON o.cnum = c.cnum
JOIN salespeople s ON o.snum = s.snum
WHERE c.city <> s.city; 

/* Q7 - Write a query that lists each order number followed by name of customer who made that order*/
 select o.onum as "Order No",
        c.cname as "Customer"
 from orders o
 join customers c on o.cnum = c.cnum;

 /* Q8 - Write a query that finds all pairs of customers having the same rating */
 SELECT 
    a.cname AS "Customer 1", 
    b.cname AS "Customer 2", 
    a.rating AS "Rating"
FROM customers a
JOIN customers b ON a.rating = b.rating
WHERE a.cnum < b.cnum;

/* Q9 - Write a query to find out all pairs of customers served by a single salesperson*/
 SELECT 
    a.cname AS "Customer 1", 
    b.cname AS "Customer 2", 
    a.snum AS "Salesperson_ID"
FROM customers a
JOIN customers b ON a.snum = b.snum
WHERE a.cnum < b.cnum;

/*Q10 - Write a query that produces all pairs of salespeople who are living in same city*/
SELECT 
    a.sname AS "SalesPerson 1", 
    b.sname AS "SalesPerson 2", 
    a.city AS "city"
FROM salespeople a
JOIN salespeople b ON a.city = b.city
WHERE a.snum < b.snum;

/*Q11- Write a Query to find all orders credited to the same salesperson who services Customer 2008*/
SELECT o.*
FROM orders o
JOIN customers c ON o.snum = c.snum
WHERE c.cnum = 2008;
/*Q12 -Write a Query to find out all orders that are greater than the average for Oct 4th */
SELECT * 
FROM orders 
WHERE amt > (
    SELECT AVG(amt) 
    FROM orders 
    WHERE odate = '1994-10-04'
);
/*Q13 - Write a Query to find all orders attributed to salespeople in London.*/
SELECT o.*, s.snameas "SalesPerson_Name", s.city as "City"
FROM orders o
join salespeople s on o.snum = s.snum
where s.city = "London";

/*Q14 - Write a query to find all the customers whose cnum is 1000 above the snum of Serres. */
select *
from customers 
where cnum >  (
             select snum + 1000
             from salespeople 
             where sname = "Serres");

/*Q15 -Write a query to count customers with ratings above San Joses average rating. */
select count(cnum) as "Customer Count" 
from customers
where rating > (
                select Avg(rating)
                from customers
                where city = 'San Jose');

 /*Q16 - Write a query to show each salesperson with multiple customers. */
 SELECT s.snum, s.sname, COUNT(c.cnum) AS "Total Customers"
FROM salespeople s
JOIN customers c ON s.snum = c.snum
GROUP BY s.snum, s.sname
HAVING COUNT(c.cnum) > 1;