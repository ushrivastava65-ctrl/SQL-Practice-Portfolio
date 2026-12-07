Use college;

-- Row Number()

Select 
name,
age,
Row_number()over (order by age)As
Row_Num
From Student;

-- Rank()

select name,
age,
Rank() over (order by age asc)as
age_rank
From student;

select name,
age,
Rank() over (order by age desc)as
age_rank
From student;

-- Dense Rank()

select name,
age,
dense_rank() over(order by age)as
dense_age_rank
From student;


select name,
age,
dense_rank() over(order by age Desc)as
dense_age_rank
From student;

-- Partition By

select name,
city,
age,
Row_number() over(partition by city
order by age desc)As
city_rank
From student; 

-- Dense rank() with Partition

select name,
city,
age,
dense_rank()over(
Partition by city 
order by age desc)as
city_rank
from student;

-- AVG() Over(Partition By)

Select name,
city,
age,
Round(avg(age) over(partition by city))
As
City_avg_age 
from student;

-- count() over (Partition by)

Select 
name,
city,
age,
count(*)over (partition by city)as
city_student_count
from student;

-- Sum() over (partition by)

Select name,
city,
age,
sum(age) Over (partition by city)as
city_total_age
from student;

-- Max() over (partition by)

select 
name,
city,
age,
max(age) over (partition by city)as
City_max_age
from student;

-- Min() over (Partition By)

Select 
name,
city,
age,
Min(age) over (partition by city)as
city_min_age
From student;

-- Lag()

select 
name,
city,
age,
lag(age) over (order by age)as
previous_lag 
 from student;
 
 -- Lead()
 
 Select 
 name,
 city,
 age,
 Lead(Age) over (order by age) as 
 next_age
 from student;
 
 -- first_value()
 
 Select 
 name,
 city,
 age,
 First_value(age) over (partition by city
 order by age desc)as
 first_age
 from student;
 
 -- Last_Value()
 
 Select 
 name,
 city,
 age,
 Last_value(age) over (partition by city
 order by age desc
 rows between unbounded preceding 
 and unbounded following
 )As Last_age
 from student;
 
 -- Ntile()
 
 select 
 name,
 city,
 Age,
 Ntile(5) over (order by age desc)as
 age_group
 from student;     
 
-- Percent_rank()

select 
name,
city,
age,
Round(percent_rank() over (order by age ), 2)as
age_percent_rank 
from student;

-- Cumulative Distribution {cume_Dist()}

Select
name,
city,
age,
Round(cume_dist() over (
order by age
),2
)
as age_cume_dist
from student;

-- Nth _value()

Select 
name,
city,
age,
nth_value(age,2)over (
order by age 
rows between unbounded preceding
 and unbounded following
 )As Second_age
 from student;
 
 -- Window Frame-Rows Between
 
 select name,
 city,
 age,
 Sum(age)over(
 order by age 
 rows Between Unbounded Preceding
 And Current Row
 )AS Running_Total
 from student;