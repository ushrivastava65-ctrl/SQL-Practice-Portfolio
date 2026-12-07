USE COLLEGE;

Select round(avg(age))
from student;

select * from student
where age >(
select avg(age)
from student
);

Select * from enrollment;

-- In Operator

select * from student 
Where id IN (
 select student_id
 from enrollment
 where course_name = 'SQL BASIC'
 );
 
 Select * from student
 where id IN(
 select student_id 
 from enrollment 
 where course_name IN('SQL Basic' ,'Python')
 );
 
 -- Any Operator
 
 select *From student
 where age > any(
 select age from student
 where city = 'Patna'
 );
 
 select *From student
 where age > any(
 select age from student
 where city In('Patna' ,'Muzaffarpur')
 );
 
 
 -- Not In operator
 
 select * from student
 where id not in (
 select student_id 
 from enrollment
 where course_name ='SQL basic'
 );
 
 select * from student
 where id Not in (
 select student_id
 from enrollment
 where course_name in ( 'SQL basic' ,'Power Bi')
 );

-- ALl Operators

Select * From student
Where age > all(
select age from student
where city = 'New Delhi'
);
 
 Select * From student
Where age > all(
select age from student
where city In ('New Delhi' ,'Agra')
);
 
 -- Corelated Sub Query
 
 Select * from STudent s
 where age > (
 select AVG(age)
 From Student 
 Where City =s.city
 );
 
 Select * from STudent s
 where age < (
 select AVG(age)
 From Student 
 Where City =s.city
 );
 
 -- Exists Operator
 
 select * from Student s
 where exists(
 Select 1 from enrollment e
 where e.student_id = s.id);
 
 -- Not Exist
 
 select * from student s 
 where Not Exists (
 select 1 from enrollment e
 where e.student_id = s.id
 );