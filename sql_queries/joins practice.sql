CREATE table if NOT EXISTS students (student_id int PRIMARY KEY AUTO_INCREMENT	,
										name VARCHAR(100) );
                                        
CREATE table if NOT EXISTS lockers (locker_id int PRIMARY KEY AUTO_INCREMENT	,
										student_id int UNIQUE,
                                        FOREIGN KEY (student_id) REFERENCES students(student_id)) ;    

CREATE table if NOT EXISTS teachers (teacher_id int PRIMARY KEY AUTO_INCREMENT	,
										name VARCHAR(100)) ;                                           

CREATE table if NOT EXISTS courses (course_id int PRIMARY KEY 	,
										course_name VARCHAR(100),
                                        teacher_id int ,
                                        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)) ;   
                                        
CREATE table if NOT EXISTS enrollments(student_id int  ,
										course_id int ,
                                        PRIMARY KEY(student_id,course_id),
                                        FOREIGN KEY (student_id) REFERENCES students(student_id),
                                        FOREIGN KEY (course_id) REFERENCES courses(course_id)) ;
                                        
                                        
-- INSERT INTO students (student_id, name) VALUES
--   (1, 'Ahmad'),
--   (2, 'Lina'),
--   (3, 'Omar');

-- INSERT INTO lockers (locker_id, student_id) VALUES
--   (1, 1),
--   (2, 2),
--   (3, NULL);

-- INSERT INTO teachers (teacher_id, name) VALUES
--   (1, 'Huda'),
--   (2, 'Karim'),
--   (3, 'Rana');

-- INSERT INTO courses (course_id, course_name, teacher_id) VALUES
--   (10, 'Math',    1),
--   (20, 'Physics', 1),
--   (30, 'English', 2),
--   (40, 'Art',     NULL);

-- INSERT INTO enrollments (student_id, course_id) VALUES
--   (1, 10),
--   (1, 20),
--   (2, 10),
--   (2, 30);    

-- one to one join to students and lockers

SELECT * 
FROM students as s
INNER join lockers as l
on l.student_id =s.student_id;

SELECT * 
FROM students as s
LEFT join lockers as l
on l.student_id =s.student_id;

SELECT * 
FROM students as s
RIGHT join lockers as l
on l.student_id =s.student_id;

-- one to many join techer with courses
SELECT * 
FROM teachers as t
INNER join courses as c
on t.teacher_id=c.teacher_id;

SELECT * 
FROM teachers as t
left join courses as c
on t.teacher_id=c.teacher_id;

SELECT * 
FROM teachers as t
RIGHT join courses as c
on t.teacher_id=c.teacher_id;

-- many to many join by bridge table   students >>>>>enrollments>>>>>>>courses
SELECT *
FROM students as s
INNER join enrollments as e
on s.student_id =e.student_id
INNER JOIN courses as c
on c.course_id=e.course_id;





SELECT *
FROM students as s
left join enrollments as e
on s.student_id =e.student_id
left JOIN courses as c
on c.course_id=e.course_id;


SELECT *
FROM students as s
right join enrollments as e
on s.student_id =e.student_id
right JOIN courses as c
on c.course_id=e.course_id;



SELECT  timestampdiff(year,"2000-06-03",current_date()) as age




                                    