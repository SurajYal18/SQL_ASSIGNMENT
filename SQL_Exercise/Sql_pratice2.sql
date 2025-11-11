-- SQL Practice – Part 2
use sakila;

-- Q1)Which actor has appeared in
-- the most films? (‘107', 'GINA', 'DEGENERES', '42') 
select a.actor_id,a.first_name,a.last_name,count(fa.film_id) as 
film_count from actor as a
join film_actor as fa on a.actor_id=fa.actor_id
Group by a.actor_id,a.first_name,a.last_name
Order by film_count desc
limit 1;

-- Q2)What is the average length of 
-- films by category? (16 rows) 
select c.name as category,
avg(f.length) as average_length
from category as c
join film_category as fc on c.category_id=fc.category_id
join film as f on fc.film_id=f.film_id
group by c.name
order by category;

-- Q3 Which film categories are long? (5 rows)
select c.name as category,
avg(f.length) as average_length
from category as c
join film_category as fc on c.category_id=fc.category_id
join film as f on fc.film_id=f.film_id
group by c.name
having avg(f.length)>(select avg(length) from film)
order by average_length desc;

-- Q4 How many copies of the film “Hunchback Impossible”
-- exist in the inventory system? (6) 
select f.title,
count(i.inventory_id) as number_of_copies
from film as f
join inventory as i on f.film_id=i.film_id
where f.title='Hunchback Impossible';

-- Q5 Using the tables “payment” and “customer” and the
-- JOIN command, list the total paid by each customer. 
-- List the customers alphabetically by last name (599 rows)
 select c.customer_id,c.first_name,c.last_name,
 sum(p.amount) as total_paid
 from customer as c
 join payment as p
 on c.customer_id=p.customer_id
 group by c.customer_id,c.first_name,c.last_name
 order by c.last_name,c.first_name;
 
 use world;
 
 -- Q1 Write a query in SQL to display the code, name, 
 -- continent and GNP for all the countries whose country 
 -- name last second word is 'd’,
 -- using “country” table. (22 rows) 
select code,name,continent,GNP
from country
where name like '%d %';

-- Q2 Write a query in SQL to display the code, name, 
-- continent and GNP of the 2nd and 3rd highest 
-- GNP from “country” table. (Japan & Germany) 
select code,name,continent,GNP
from country
order by gnp desc 
limit 2 offset 1;

