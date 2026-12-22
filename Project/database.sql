create database d1;
use d1;
create table student(name varchar(10), rollno varchar(10) primary key,mobileno varchar(10) unique);
create table department(dep_id varchar(10) primary key,dep_name varchar(10),rollno varchar(10) ,foreign key(rollno) references student(rollno));
desc student;
desc department;
insert into student values("bhumika",1,7640034531);
insert into student values("Sanika",2,3452276541);
insert into student values("sakshi",3,7640031131);
insert into student values("prachi",4,9404288867);
insert into student values("josna",5,4563382641);
insert into student values("bhumka",6,2546634219);

select *from student;
insert into department values(1,"cs",1);
insert into department values(2,"It",2);
insert into department values(3,"aiml",3);
insert into department values(4,"mech",4);
insert into department values(5,"aids",5);
select *from department;

select name from student where rollno=2;
select * from student where rollno=2;
select * from student where name="bhumika";
DELETE FROM student
WHERE rollno = '6';

select * from student where rollno>=3;
update student set name="kavari" where rollno='1';
delete from student where rollno='1';
delete from department where rollno='1';
select name from student order by name asc;
select * from department order by dep_name asc;
select distinct name from student;
select count(*) from student;
select max(rollno)from student;
select avg(rollno)from student;
select sum(rollno)from student;

select student.name,department.dep_name
from student
inner join department
on student.rollno=department.rollno;