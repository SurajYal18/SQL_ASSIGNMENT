-- SQL PART-1
-- Using Sakila

-- Q1 Display all tables available in the database “sakila” 

use sakila;
show tables;

-- Q2 Display structure of table “actor”. (4 row) 

describe actor;

-- Q3 Display the schema which was used to create table “actor” and view the 
-- complete schema using the viewer. (1 row) 
show create table actor;

-- Q4 Display the first and last names of all actors 
-- from the table actor. (200 rows) 
select first_name,last_name from actor;

-- Q5 Which actors have the last name ‘Johansson’. (3 rows) 
select * from actor
where last_name='Johansson';

-- Q6 Display the first and last name of each actor
-- in a single column in upper case letters. 
-- Name the column Actor Name. (200 rows) 

select Upper(Concat(first_name, ' ',last_name)) as 'Actor Name'
from actor;

-- Q7 You need to find the ID number, first name, and last name of an actor, of whom you know only the first name, "Joe." What is one query would 
-- you use to obtain this information? (1 row) 

select actor_id,first_name,last_name 
from actor
where first_name='Joe';

-- Q8 Which last names are not repeated? (66 rows) 
select last_name from actor
group by last_name
having count(*)=1;

-- Q9 List the last names of actors, as well as 
-- how many actors have that last 

SELECT last_name,COUNT(*) AS name_count
FROM actor
GROUP BY last_name;

-- Q10 Use JOIN to display the first and last names,
-- as well as the address, of each staff member. 
-- Use the tables “staff” and “address”. (2 rows)

select s.first_name,s.last_name,a.address
from staff as s 
join address as a
on s.address_id=a.address_id;

-- using world 
-- Q1)Display all columns and 10 rows
-- from table “city”.(10 rows) 
use world;
select * from  city
limit 10;

-- Q2 Modify the above query to display
-- from row # 16 to 20 with all columns. (5 rows)
select * from  city
limit 5 offset 15;

-- Q3 How many rows are available in the table city. 
-- (1 row)-4079. 
select count(*) as total_city 
from city;

-- Q4) Using city table find out which is the most populated city. 
-- ('Mumbai (Bombay)', '10500000') 

select * from city
order by population desc
limit 1;

-- Q5 Using city table find out the least populated city. 
-- ('Adamstown', '42') 
select * from city
order by population
limit 1;

-- Q6 Display name of all cities 
-- where population is between 670000 to 700000. (13 rows) 
select name from city
where population between 670000 and 700000;

-- Q7 Find out 10 most populated cities and display 
-- them in a decreasing order i.e. most populated city 
-- to appear first. 
select * from city
order by population desc
limit 10;

-- Q8 Order the data by city name
-- and get first 10 cities from city table.
select * from city
order by name
limit 10;

-- Q9 Display all the districts of USA where population 
-- is greater than 3000000, from city table. (6 rows)
select District from city
where population > 3000000 and CountryCode='USA';

-- Q10 What is the value of name and population in 
-- the rows with ID =5, 23, 432 and 2021. Pl. 
-- write a single query to display the same. (4 rows). 
select name,population 
from city 
where id in (5,23,432,2021);

