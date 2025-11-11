-- Q.1 What is the title of the 
-- album with AlbumId 67? 
SELECT Title FROM Album
WHERE AlbumId='67';

-- Q.2 Find the name and length (in seconds) 
-- of all tracks that have length between
-- 50 and 70 seconds.
SELECT Name, Milliseconds/1000 as length_in_seconds
from Track
WHERE (Milliseconds/1000) BETWEEN 50 and 70;
 
-- Q.3 List all the albums by artists with the word 
-- ‘black’ in their name.
select al.title as album_title,
ar.name as artist_name
from album as al
join artist as ar on ar.ArtistId=al.ArtistId
where lower(ar.name) like '%black%';

-- Q.4 Provide a query showing a unique/distinct list 
-- of billing countries from the Invoice table
SELECT DISTINCT BillingCountry
from Invoice
ORDER by BillingCountry;

-- Q.5 Display the city with highest sum total invoice. 
select BillingCity,sum(total) as total_amount
from Invoice
GROUP by BillingCity
ORDER by total_amount DESC
limit 1;

-- Q.6 Produce a table that lists each country and the number 
-- of customers in that country. (You only need to 
-- include countries that have customers) in descending order.
-- (Highest count at the top)
SELECT Country,count(*) as Customer_count
from Customer
GROUP by Country
order by customer_count desc;

-- Q.7 Find the top five customers in terms of sales i.e. 
--find the five customers whose total combined invoice amounts 
--are the highest. Give their name, CustomerId and total invoice amount. Use join
select c.customerid,c.firstname || ' ' || c.lastname as customer_name,
sum(i.total) as total_invoice_amount
from customer c
join invoice i on i.customerid = c.customerid
group by c.customerid
order by total_invoice_amount desc
limit 5;

-- Q.8 Find out state wise count of customerID and list the 
-- names of states with count of customerID in decreasing order. 
--Note:- do not include where states is null value. 
select state,count(customerid) as customer_count
from customer
where state is not null
group by state
order by customer_count desc;

-- Q.9 How many Invoices were there in 2021 and 2022? 
select substr(InvoiceDate, 1, 4) as year,
count(invoiceid) as invoice_count
from invoice
where substr(InvoiceDate, 1, 4) in ('2021', '2022')
group by year;

-- Q.10 Provide a query showing only the Employees who are Sales Agents.
select employeeid,firstname || ' ' || lastname as employee_name,title
from employee
where title = 'Sales Support Agent';


