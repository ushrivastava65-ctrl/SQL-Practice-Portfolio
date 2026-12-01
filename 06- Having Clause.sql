Use college;

-- Having Count()

select city, count(*) As total_student
From student
Group By city 
having Count(*) > 1;

select city, count(*) As total_student
From student
Group By city 
having Count(*) > 2;

-- Having Average

Select city, count(*) As avg_age 
From student 
group by City 
Having avg(age) > 25;

Select city, count(*) As avg_age 
From student 
group by City 
Having avg(age) > 20;

select city, count(*) As total_student
From student
Group By city
Having COunt(*) > 2;

-- Having Sum 

Select city, Sum(age) as Total_age 
From student
Group by city
Having sum(age) > 20;

Select city, Sum(age) as Total_age 
From student
Group by city
Having sum(age) < 25;

Select city, Sum(age) as Total_age 
From student
Group by city
Having sum(age) > 50;

-- Having Max()

Select city, Max(Age) As Max_age 
From student 
group by city
Having Max(age) > 22;

Select city, Max(age) As Max_age 
From student
Group by city
Having Max(age) < 22;

-- Having MIn()

Select city,Min(Age) As Min_age
From student 
Group By city
Having Min(Age) > 22;
 
Select city,Min(Age) As Min_age
From student 
Group By city
Having Min(Age) < 22;

-- Having with And 

Select city,
min(age) as Min_age,
Max(age) as Max_age 
From student
Group by city
Having Min(age) > 18
And MAx(age) < 25;
 
Select city,
min(age) as Min_age,
Max(age) as Max_age 
From student
Group by city
Having Min(age) > 24
And MAx(age) < 26;

-- Having with OR

Select city, Max(age) as max_age
From Student 
group by city
Having Max(age) > 18
Or Min(age) < 22;

Select city, Max(age) as max_age
From Student 
group by city
Having Max(age) > 20
Or Min(age) < 25;

-- Where VS Having Clause

Select city, avg(age) as average_age
from student
Where Age > 18
Group By city
Having Avg(age)>20;

Select city, avg(age) as average_age
from student
Where Age > 22
Group By city
Having Avg(age)> 25;

-- Using Round To Exact Data 

Select city, Round(avg(age)) as average_age
from student
Where Age > 18
Group By city
Having Avg(age)>20;

Select city, Round(avg(age)) as average_age
from student
Where Age > 22
Group By city
Having Avg(age)> 25;

-- WHere + Having With COUNT()

Select city, Count(*) As Total_student
From Student 
Where age > 18
Group by city 
Having Count(*) > 2;



