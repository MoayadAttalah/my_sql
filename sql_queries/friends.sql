drop DATABASE if EXISTS friendship;
CREATE DATABASE IF NOT EXISTS friendship;
use friendship;
CREATE TABLE users (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  created_at DATETIME,
  updated_at DATETIME
);

CREATE TABLE friendships (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  friend_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (friend_id) REFERENCES users(id)
);

insert into users (first_name,last_name ,created_at,updated_at) values ("Amy","Griver",NOW(),NOW()),
                                                ("Eli","Byers",NOW(),NOW()),
                                                ("Marky","Mark",NOW(),NOW()),
                                                ("Big","Bird",NOW(),NOW()),
                                                ("Kermit","the frog",NOW(),NOW()),
                                                ("moayad","att",NOW(),NOW());



-- insert into friendships(user_id,friend_id) values(1,2) ,(1,4),(1,6),(2,1),(2,3),(2,5) ,(3,2),(3,5),(4,3),(5,1),(5,6),(6,2),(6,3);  
insert into friendships(user_id,friend_id) values(1,2) ,(1,4),(1,5),(2,5),(2,3) ,(3,4); 
select * from users;
select * from friendships;       

-- display as the pic in the assignment 
select u.first_name,u.last_name ,uf.first_name,uf.last_name
from users as u
join friendships as f
on u.id =f.user_id
join users as uf 
on uf.id=f.friend_id;

-- Return all users who are friends with the first user, and make sure their names are displayed in the results.
select uf.first_name,uf.last_name
from users as u
join friendships as f
on u.id =f.user_id
join users as uf 
on uf.id=f.friend_id
WHERE user_id =1;

-- NINJA Query: Return the count of all friendships
SELECT COUNT(id) as number_of_relation_ships
FROM friendships;

-- NINJA Query: Find out who has the most friends and return the count of their friends.

select u.first_name,u.last_name ,count(f.friend_id) as "number of friends"
from users as u
join friendships as f
on u.id =f.user_id
GROUP BY u.first_name,u.last_name
LIMIT 1;

-- NINJA Query: Return the friends of the third user in alphabetical order
select uf.first_name,uf.last_name
from users as u
join friendships as f
on u.id =f.user_id
join users as uf 
on uf.id=f.friend_id
WHERE user_id =3
ORDER BY first_name
