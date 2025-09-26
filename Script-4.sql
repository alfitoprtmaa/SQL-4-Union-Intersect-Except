-- 1. Distinct countries of all our customers and suppliers in alphabetical order
select c.country from customers c
union select s.country from suppliers s
order by country asc;

-- 2. All list of countries of our suppliers and customers, with a record for each one
select c.country from customers c
union all select s.country from suppliers s
order by country asc;

-- 3. Find the number of customer and supplier pairs that are in the same country
select count(*)
from (
	select c.country from customers c 
	intersect 
	select s.country from suppliers s)
as total_pairs;

-- 4. Cities we have a supplier with no customer
select s.city from suppliers s
except select c.city from customers c;

-- 5. How many customers do we have in cities without suppliers
select count(*)
from (
	select c.city from customers c
	except 
	select s.city from suppliers s)
as city;
