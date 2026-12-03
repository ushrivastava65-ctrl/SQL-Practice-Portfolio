use college;

select * from student;

CREATE TABLE  Enrollment(
Enrollment_Id INT Primary KEY
auto_increment, 
Student_id Int,
Course_Name Varchar(100)
); 

select * From enrollment;

Insert INTO enrollment(student_id ,course_name)
Values(1 ,'SQL BASIC');
Insert INTO enrollment(student_id ,course_name)
Values(2, 'Advanced Excel');
Insert INTO enrollment(student_id ,course_name)
Values
(3, 'Data analyst'),
(4, 'Python'),
(5, 'Data Structure'),
(6, 'Data Science'),
(7, 'Linux'),
(8, 'C++');

Insert INTO enrollment(student_id ,course_name)
Values
(9, 'Power Bi');
Insert INTO enrollment(student_id ,course_name)
Values
(10, 'Tableu'),
(11, 'DSA'),
(12, 'Linux'),
(13, 'Figma'),
(14, 'Mongo DB');

-- Inner Join

Select student.id AS Student_id ,
student.name AS Student_namne ,
enrollment.course_name AS Course_Name
From student 
Inner Join enrollment
ON Student.id = enrollment.student_id;

-- Left Join 

Select 
Student.id AS Student_id ,
Student.name AS Student_name ,
enrollment.course_name AS Course_name
From student
Left Join enrollment
On student.id = enrollment.student_id;

-- Left Join With Is Null

Select 
Student.id AS Student_id ,
Student.name AS Student_name ,
enrollment.course_name AS Course_name
From student
Left Join enrollment
On student.id = enrollment.student_id
Where enrollment.student_id is Null;

-- Right Join

Select 
student.id AS Student_ID,
student.name AS Student_Name,
enrollment.course_name AS Course_name
From student
right join enrollment
On student.id = enrollment.student_id;

