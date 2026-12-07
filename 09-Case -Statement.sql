use college;

-- Case with Else

Select name,
age,
Case 
when age >= 18 Then 'adult'
else 'Minor'
End AS Age_category
from student;

-- Multiple When

Select Name,
Age ,
Case
 when age >= 25 Then 'Senior'
 When age >= 18 Then 'Adult'
 Else 'Minor'
 end AS Age_category
 from student;
 
 -- Case Statement with Orde By
 
 Select 
 name,
 age,
 case 
 when age >=25 Then 'senior'
 When age >=18 Then 'Adult'
 else 'Minor'
 End AS Age_category
 From Student
 Order By 
 case 
 When age >= 25 THEN 1
When age >= 18 Then 2
Else 3
end;

--  CASE with Aggregate Function

Select
count(case when age >= 25 Then 1 End)
AS Senior_count,
count(case when age >= 18 and age < 25 Then 1 End)
As Adult_count,
count(case when age < 18 Then 1 end)
AS minor_count
From student; 
 
