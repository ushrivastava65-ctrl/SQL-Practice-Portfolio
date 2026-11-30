use college;

Select Count(*) From Student;
  
Select Sum(Age)
From student;

Select avg(age)
from student;

Select MAX(Age)
from student;

select min(age)
from student;

Select city, count(*)
From student
Group By city;

Select count(*)From student 
Where City = 'patna'; 

Select city, Sum(age)
from student 
Group by city;

Select city, avg(age)
from student 
Group by city;

Select city, max(age)
from student 
Group by city;

Select city, min(age)
from student 
Group by city;

Select city, Round(avg(age))
from student 
group by city;

Select city, Round(avg(age))
from student 
where city = 'patna';

Select city, avg(age)
from student 
Where city = 'patna';

Select round(avg(age), 2) 
as overall_average 
from student;

select round(avg(age), 2) overall_average,
round(avg(case when city ='Patna' Then age end ), 2)
As Patna_average from student;



