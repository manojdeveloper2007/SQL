# create database
create database college_db;

# use this db
use college_db;

# create a student table

create table students (
    id INT primary key ,
    name varchar(100) not null ,
    age int,
    department varchar(100),
    ph_no bigint unique
);

# insert into table

insert into students values (4,'Ravi',20,'CSE',9832174312);
insert into students values (25,'Priya',21,'EEE',9935174312);
insert into students values (13,'Arun',23,'IT',8132174312);
insert into students values (2,'Manoj',19,'CSE',7832600312);
insert into students values (9,'Divya',20,'ECE',9003213120);

# describe our table
describe students;

# Display all students.
select * from students;

# Display only name and department.
select students.name , students.department from students;

# Find students whose age = 20.
select students.name from students where age=20;

# Find students in CSE department.
select students.name from students where department = 'CSE';

# Display students sorted by age (ascending).
select * from students order by age;

# Display only first 2 students.
select * from students limit 2;

# Change Priya's age to 23.
update students set age = 23 where name='Priya';

# Update department of Arun to CSE.
update students set department = 'CSE' where name =  'Arun';

# Increase age of all students by 1.
update students set age = age + 1;

# Delete student whose id = 1.
delete from students where id=1;

# Delete all students in ECE department.
delete from students where department = 'ECE';

# Add a column email VARCHAR(50).
alter table students add column email varchar(50) unique ;

# Change datatype of age to TINYINT.
alter table students modify age tinyint;

# Rename column department → dept.
alter table students change department dept varchar(50);

# Remove column email.
alter table students drop column email;

# Count number of students.
select count(students.id) from students;

# Find maximum age.
select max(students.age) from students;

# Find students whose name starts with 'A'.
select name from students where name like 'M%';