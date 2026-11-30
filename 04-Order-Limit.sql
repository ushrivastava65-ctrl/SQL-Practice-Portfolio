Use college;

-- Display First Three Student

Select * From Student 
Limit 3;

-- Display First Five Student

Select * From student 
limit 5;

-- Display Last Three Student

Select * From student 
order by id DESC
limit 3;

-- Display Last Five Student

Select * from student 
Order by id DESC
Limit 5;

-- Skip First 2 students and display next 3

Select * From student 
order by id ASC
Limit 3 Offset 2;

-- Skip First 3 students and display next 2

Select * from student
order by id asc
Limit 2 offset 3; 
