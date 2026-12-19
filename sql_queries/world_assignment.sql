-- one by inner join
use world;
SELECT name, language,percentage 
FROM countries 
INNER JOIN languages on countries.id=languages.country_id
where language='Slovene'
ORDER BY percentage DESC
;

-- use allies 
use world;
SELECT name, language,percentage 
FROM countries as coun
INNER JOIN languages as lang on coun.id=lang.country_id
where language='Slovene'
ORDER BY percentage DESC
;

-- two

SHOW TABLES;
SELECT co.name, COUNT(ci.name ) as "cites"
FROM countries AS co
INNER join cities as ci
on ci.country_id=co.id
GROUP BY co.name 
ORDER BY COUNT(ci.name ) DESC ;

-- three
SELECT name ,population,country_id
FROM cities  
where country_id= 136;


-- four

SELECT  name, language,percentage 
FROM countries 
 JOIN languages on countries.id=languages.country_id
where percentage >89
ORDER BY  percentage DESC

;

-- five  

SELECT name ,surface_area , population 
FROM countries
where surface_area<501 and population>100000;

-- six
SELECT name ,government_form,capital,life_expectancy
FROM countries
WHERE government_form='Constitutional Monarchy' and capital > 200 AND life_expectancy>75;
 

-- siven
SELECT co.name as country_name,ci.name ascity_name, ci.district,ci.population
FROM countries AS co
INNER join cities as ci
on ci.country_id=co.id
WHERE co.name ='Argentina' and ci.district='Buenos Aires' and ci.population>500000;

-- eight

SELECT region ,count(name) as countries
 FROM countries
GROUP BY region
ORDER BY count(name) DESC
