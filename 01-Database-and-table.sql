use college;

CREATE TABLE student (
id INT primary key,
NAME VARCHAR(50),
Age int not null
);

INSERT INTO student VALUES(1, "AMAN", 26);
INSERT INTO student VALUES(2, "SHRADHA", 24);

SELECT * FROM student;

alter table student
add column city VARCHAR(50);



DESCRIBE student;


SELECT * FROM student;


alter table student
add column email VARCHAR(50);

UPDATE student
set email = 'vufcfghvutff@gmail.com'
WHERE id = 4;
UPDATE student
set email = 'uydwdyfyyvd@gmail.com'
WHERE id = 1;
UPDATE student 
set email = case 
WHEN id = 7 then 'amit@gmail.com'
when id = 6 then 'vikash@gmail.com'
when id = 2 then 'shradha@gmail.com'
end
Where id in (7 ,6 ,2);

USE college;

alter table student
add column address varchar(50);

update student
set address = "gfdsjgukfuirehfkubjhsb"
where id = 1;


UPDATE  student
set address = case
when id = 2 then 'gdsyugfyfeyuydgauihiu'
when id = 3 then 'hjsagufbqniowdhhb'
when id = 4 then 'hdsyufgiuwegfyugwyfwy'
when id = 6 then 'gdagigwhfgyewguegfwfi'
when id = 7 then 'gaygedqugjyhfqwyfeyvdvd'
end
where id in (2,3,4,6,7);
	
insert into student
values(8 ,'ABHINAV' ,26 ,'Goa' ,'dwheiushun@gmail.com' ,'hisgfysiugfygwqdbiyqwg');

INSERT INTO student (name, age, city, email, address)
VALUES
('Amit Kumar', 21, 'Patna', 'amit@example.com', 'Boring Road'),
('Priya Sharma', 22, 'Delhi', 'priya@example.com', 'Lajpat Nagar'),
('Rahul Verma', 23, 'Noida', 'rahulv@example.com', 'Sector 62'),
('Neha Singh', 20, 'Lucknow', 'neha@example.com', 'Hazratganj'),
('Rohit Gupta', 24, 'Greater Noida', 'rohit@example.com', 'Alpha 1'),
('Anjali Kumari', 21, 'Patna', 'anjali@example.com', 'Kankarbagh'),
('Vikas Yadav', 22, 'Gurgaon', 'vikas@example.com', 'Sector 14'),
('Pooja Mishra', 23, 'Varanasi', 'pooja@example.com', 'Lanka'),
('Saurabh Raj', 20, 'Ranchi', 'saurabh@example.com', 'Main Road'),
('Sneha Patel', 22, 'Jaipur', 'sneha@example.com', 'Malviya Nagar'),
('Karan Singh', 25, 'Delhi', 'karan@example.com', 'Rohini'),
('Divya Verma', 21, 'Noida', 'divya@example.com', 'Sector 18'),
('Manish Kumar', 24, 'Patna', 'manish@example.com', 'Rajendra Nagar'),
('Riya Gupta', 20, 'Lucknow', 'riya@example.com', 'Aliganj'),
('Abhishek Roy', 23, 'Kolkata', 'abhishek@example.com', 'Salt Lake'),
('Simran Kaur', 22, 'Chandigarh', 'simran@example.com', 'Sector 17'),
('Deepak Sharma', 25, 'Agra', 'deepak@example.com', 'Sikandra'),
('Nisha Kumari', 21, 'Greater Noida', 'nisha@example.com', 'Delta 1');
