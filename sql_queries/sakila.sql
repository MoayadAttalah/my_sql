-- 1. What query would you run to get all the customers inside city_id = 312? Your query should return the customer's first name, last name, email, and address.
SELECT first_name,last_name,email,address FROM
customer as cus
INNER JOIN
address as ad
on ad.address_id=cus.address_id
INNER JOIN 
city as ci
on ci.city_id=ad.city_id
WHERE ci.city_id=312;
-- 2. What query would you run to get all comedy films? Your query should return the film title, description, release year, rating, special features, and genre (category).

SELECT title,description,release_year,rating,name from 
film 
join film_category
on film_category.film_id =film.film_id
JOIN category
on category.category_id=film_category.category_id
where category.name='Comedy';

-- 3. What query would you run to get all the films joined by actor_id=5? Your query should return the actor ID, name, film title, description, and release year

SELECT a.actor_id, concat(a.first_name ,a.last_name) as actro_name ,title,description,release_year  from
film as f
JOIN 
film_actor as fa
on fa.film_id=f.film_id
JOIN 
actor as a
on fa.actor_id=a.actor_id
WHERE a.actor_id=5;


-- 4. What query would you run to get all the customers in store_id = 1 and inside these cities (1, 42, 312, and 459)? Your query should return the customer's first name, last name, email, and address.
SELECT first_name,last_name,email,address FROM
customer as cus
INNER JOIN
address as ad
on ad.address_id=cus.address_id
INNER JOIN 
city as ci
on ci.city_id=ad.city_id
WHERE store_id=1 and (ci.city_id=1 or ci.city_id=42 or ci.city_id=312 or ci.city_id=459);

-- 5. What query would you run to get all the films with a "rating = G" and "special feature = behind the scenes", joined by actor_id = 15?
--  Your query should return the film title, description, release year, rating, and special feature. Hint: You may use the LIKE function to get the 'behind the scenes' part.


SELECT f.title,f.description,f.release_year,f.rating,f.special_features
FROM film AS f
JOIN film_category AS fc
  ON fc.film_id = f.film_id
JOIN category AS c
  ON c.category_id = fc.category_id
JOIN film_actor AS fa
  ON fa.film_id = f.film_id
JOIN actor AS a
  ON a.actor_id = fa.actor_id
WHERE f.rating = 'G'
  AND f.special_features LIKE '%behind the scenes%' AND a.actor_id=15;


-- 6. What query would you run to get all the actors joining the film_id = 369? Your query should return the film_id, title, actor_id, and actor_name.
SELECT f.film_id,f.title,a.actor_id,concat(a.first_name," " , a.last_name)as actor_name
FROM film AS f
JOIN film_category AS fc
  ON fc.film_id = f.film_id
JOIN category AS c
  ON c.category_id = fc.category_id
JOIN film_actor AS fa
  ON fa.film_id = f.film_id
JOIN actor AS a
  ON a.actor_id = fa.actor_id
  where f.film_id=369;

-- 7. What query would you run to get all drama films with a rental rate of 2.99? Your query should return the 
-- film title, description, release year, rating, special features, and genre (category).
SELECT f.title,f.description,f.release_year,f.rating,f.special_features,c.name as genra from 
film as f
join film_category as fc
on fc.film_id =f.film_id
JOIN category as c
on c.category_id=fc.category_id

where c.name='Drama' and f.rental_rate=2.99 ;



-- 8. What query would you run to get all the action films joined by SANDRA KILMER? Your query should return the film title, description, release year, rating, special features, genre (category), and actor's first and last name.

SELECT f.title,f.description,f.release_year,f.rating,f.special_features,cat.name as genra, concat(a.first_name,a.last_name) as actor_name from
film as f
JOIN 
film_actor as fa
on fa.film_id=f.film_id
JOIN 
actor as a
on fa.actor_id=a.actor_id
JOIN film_category as fc
on fc.film_id =f.film_id
join category as cat 
on fc.category_id=cat.category_id
where cat.name LIKE "%action%"
and concat(a.first_name,a.last_name)="SANDRAKILMER"




