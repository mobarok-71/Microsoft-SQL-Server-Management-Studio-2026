ALTER DATABASE Department MODIFY NAME = SQL_Exam_Practice;


CREATE TABLE Department (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(50) NOT NULL,
    building   VARCHAR(30)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    dept_id    INT,
    age        INT,
    gender     CHAR(1),
    city       VARCHAR(30),
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id   VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    credit      INT,
    dept_id     INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Result (
    result_id  INT PRIMARY KEY,
    student_id INT,
    course_id  VARCHAR(10),
    marks      INT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id)  REFERENCES Course(course_id)
);



INSERT INTO Department (dept_id, dept_name, building) VALUES
(1, 'CSE', 'A'),
(2, 'EEE', 'B'),
(3, 'BBA', 'C'),
(4, 'English', 'D');

INSERT INTO Student (student_id, name, dept_id, age, gender, city) VALUES
(101, 'Rahim', 1, 20, 'M', 'Dhaka'),
(102, 'Karim', 1, 21, 'M', 'Chattogram'),
(103, 'Sumi', 2, 20, 'F', 'Dhaka'),
(104, 'Nila', 3, 22, 'F', 'Sylhet'),
(105, 'Tanvir', 2, 21, 'M', 'Khulna'),
(106, 'Mitu', 1, 20, 'F', 'Dhaka'),
(107, 'Arif', NULL, 23, 'M', 'Rajshahi');

INSERT INTO Course (course_id, course_name, credit, dept_id) VALUES
('C101', 'Database', 3, 1),
('C102', 'Programming', 3, 1),
('C103', 'Circuits', 3, 2),
('C104', 'Marketing', 3, 3)
('C105', 'Literature', 2, 4);


INSERT INTO Result (result_id, student_id, course_id, marks) VALUES
(1, 101, 'C101', 85),
(2, 101, 'C102', 78),
(3, 102, 'C101', 62),
(4, 102, 'C102', 55),
(5, 103, 'C103', 91),
(6, 104, 'C104', 48),
(7, 105, 'C103', 73),
(8, 106, 'C101', 95),
(9, 106, 'C102', 88);

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Result;

SELECT 
    s.student_id,
    s.name AS student_name,
    s.age,
    s.gender,
    s.city,
    d.dept_id,
    d.dept_name,
    d.building,
    c.course_id,
    c.course_name,
    c.credit,
    r.result_id,
    r.marks
FROM Student s
LEFT JOIN Department d ON s.dept_id = d.dept_id
LEFT JOIN Result r ON s.student_id = r.student_id
LEFT JOIN Course c ON r.course_id = c.course_id;

select s.name, d.dept_name from Department d
inner join Student s on s.dept_id=d.dept_id;

select s.name, d.dept_name from Department d
Left join Student s on s.dept_id=d.dept_id;

select d.dept_name, c.course_name from Department d
Right join Course c on d.dept_id=c.dept_id;

SELECT s.name
FROM Student s
LEFT JOIN Result r ON s.student_id = r.student_id
WHERE r.result_id IS NULL;

SELECT s.name,  r.marks
FROM Result r
INNER JOIN Student s ON r.student_id = s.student_id;

SELECT s.name, c.course_name, r.marks
FROM Result r
INNER JOIN Student s ON r.student_id = s.student_id
INNER JOIN Course  c ON r.course_id  = c.course_id;


select s.name, d.dept_name, c.course_name, r.marks 
from Student s
inner join Department d on s.dept_id=d.dept_id
INNER JOIN Result r on s.student_id=r.student_id
INNer join Course c on r.course_id=c.course_id;


select s.name , sum(r.marks) as sum_Marks, avg(r.marks) as avg_marks
from Student s
INNer join Result r on s.student_id= r.student_id
GROUP BY s.student_id, s.name;


select d.dept_name, count(s.student_id) as total_students
from Department d
left join Student s on d.dept_id=s.dept_id
Group By d.dept_id, d.dept_name;


select c.course_name
from Course c
left join result r on c.course_id=r.course_id
where r.result_id is Null;

select s.name , r.marks,
case
when r.marks>=80 then 'A+'
when r.marks>=70 then 'A'
when r.marks>=60 then 'B'
when r.marks>=50 then 'C'
else 'F'
end as Grade_point
from Result r
join Student s on r.student_id=s.student_id;

select result_id , marks,
case
when marks>=50 then 'Pass'
else 'Fail'
end as Result_Number
from Result;

select Garde, Count(*) as total
from (
select
case
when marks>=80 then 'A+'
when marks >=70 then 'A'
when marks >=60 then 'B'
when marks>=50 then 'C'
else 'F'
end as Garde

from Result )
as t
group by Garde;



select result_id, marks,
case
when marks>=80 then 'Distnction'
when marks>=50 then 'Pass'
else 'Fail'
end as Remark
from Result;

SELECT d.dept_name,
  SUM(CASE WHEN r.marks >= 50 THEN 1 ELSE 0 END) AS passed,
  SUM(CASE WHEN r.marks <  50 THEN 1 ELSE 0 END) AS failed
FROM Result r
JOIN Student s    ON r.student_id = s.student_id
JOIN Department d ON s.dept_id    = d.dept_id
GROUP BY d.dept_name;



select result_id , marks,
case when marks between 45 and 49 then marks +5 else marks end as final_Marks
from Result;

select name, City, age,
case
when City='Dhaka' and age= 20 then 'Local Young'
else 'Local Man'
end as Category
from Student;

SELECT 
    s.name, 
    d.dept_name
FROM Student s
JOIN Department d ON s.dept_id = d.dept_id
where dept_name='CSE';

select 
s.student_id,
s.name,
s.dept_id,
s.city
from Student s 
where exists ( select 1 from Result r where r.student_id=s.student_id);




select s.name,
(select count(*) From Result r where r.student_id = s.student_id) as courses_taken
from Student s;







WITH student_avg AS (
    SELECT s.name, AVG(r.marks) AS avg_marks
    FROM Student s
    JOIN Result r ON s.student_id = r.student_id
    GROUP BY s.student_id, s.name
)
SELECT name, avg_marks,
  CASE
    WHEN avg_marks >= 80 THEN 'Excellent'
    WHEN avg_marks >= 60 THEN 'Good'
    ELSE 'Needs Improvement'
  END AS performance
FROM student_avg;



