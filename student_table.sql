create database 10_8;
use 10_8;

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    course_id INT,
    gpa NUMERIC(3, 2)
);

INSERT INTO students (first_name, last_name, age, course_id, gpa) VALUES
('John', 'Doe', 20, 1, 3.5),
('Jane', 'Smith', 22, 2, 3.8),
('Mike', 'Johnson', 21, 1, 3.2),
('Emily', 'Davis', 23, 3, 3.9),
('Sarah', 'Miller', 20, 2, 3.4),
('David', 'Wilson', 22, 3, 3.7),
('Laura', 'Brown', 21, 1, 3.6),
('Tom', 'Jones', 20, 2, 3.3),
('Anna', 'Garcia', 23, 3, 3.5),
('Chris', 'Martinez', 21, 1, 3.4),
('Sophia', 'Lopez', 22, 2, 3.9),
('Daniel', 'Gonzalez', 20, 3, 3.2);


CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    instructor VARCHAR(50)
);

INSERT INTO courses (course_name, instructor) VALUES
('Mathematics', 'Dr. Albert Einstein'),
('Physics', 'Dr. Isaac Newton'),
('Computer Science', 'Dr. Alan Turing');


/*1*/
select first_name,last_name,course_name from students s
join courses c
on c.course_id=s.course_id;

/*2*/
select course_name,count(*) as no_student from students s
join courses c
on c.course_id=s.course_id
group by course_name;

/*3*/
select course_name,count(*) as no_student from students s
join courses c
on c.course_id=s.course_id
group by course_name
having no_student>2;


/*4*/
select course_name,avg(gpa) as avg_gpa from students s
join courses c
on c.course_id=s.course_id
group by course_name;

/*5*/
select instructor,avg(gpa) as avg_gpa from students s
join courses c
on c.course_id=s.course_id
group by instructor;

/*6*/
select first_name,last_name,course_name,gpa from students s
join courses c
on c.course_id=s.course_id
order by course_name asc,gpa  desc;

/*7*/
select c.course_name,count(*) as no_student from students s
join courses c
on c.course_id=s.course_id
where s.gpa>3.5
group by c.course_name;

/*8*/
select c.course_name,count(*) as no_student,avg(gpa) from students s
join courses c
on c.course_id=s.course_id
group by c.course_name
having avg(gpa)>3.5;


/*9*/
select course_name,count(*) as no_student from students s
join courses c
on c.course_id=s.course_id
group by course_name
order by no_student desc;


/*10*/
select course_name,count(*) as no_student from students s
join courses c
on c.course_id=s.course_id
group by course_name
having no_student>2
order by no_student desc;

/*11*/
use 10_8;
select first_name,last_name,course_name from students s
join courses c
on c.course_id=s.course_id
where instructor="Dr. Albert Einstein";

/*12*/
select course_name,avg(age) from students s
join courses c
on c.course_id=s.course_id
group by course_name
order by course_name;

/*13*/
select course_name,count(*) as no_student from students s
join courses c
on c.course_id=s.course_id
where age>21 and gpa>3
group by course_name
order by course_name;

/*14*/
select course_name,min(age) from students s
join courses c
on c.course_id=s.course_id
group by course_name
order by course_name;

/*15*/
select course_name,avg(gpa) from students s
join courses c
on c.course_id=s.course_id
group by course_name
having avg(gpa)>3.2
order by avg(gpa);

/*16*/
select instructor,count(course_name) as ccn from students s
join courses c
on c.course_id=s.course_id
group by instructor
having avg(gpa)>3.5 and ccn>2
order by ccn;

/*17*/
select course_name,max(gpa) as mgpa from students s
join courses c
on c.course_id=s.course_id
group by course_name
having mgpa>3.7 and count(first_name)>10
order by course_name;




