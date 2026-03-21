create database assignment;
use assignment;
CREATE TABLE Worker (
    WORKER_ID INT PRIMARY KEY,
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    SALARY DECIMAL(10,2),
    JOINING_DATE DATE,
    DEPARTMENT VARCHAR(50)
);


INSERT INTO Worker VALUES
(1, 'Monika', 'Arora', 100000, '2020-02-20', 'HR'),
(2, 'Niharika', 'Verma', 80000, '2020-06-11', 'Admin'),
(3, 'Vishal', 'Singhal', 300000, '2020-02-20', 'HR'),
(4, 'Amitabh', 'Singh', 500000, '2020-02-20', 'Admin'),
(5, 'Vivek', 'Bhati', 500000, '2020-06-11', 'Admin'),
(6, 'Vipul', 'Diwan', 200000, '2020-06-11', 'Account'),
(7, 'Satish', 'Kumar', 75000, '2020-01-20', 'Account'),
(8, 'Geetika', 'Chauhan', 90000, '2020-04-11', 'Admin');

CREATE TABLE Student (
    StdID INT PRIMARY KEY,
    StdName VARCHAR(100),
    Sex VARCHAR(10),
    Percentage DECIMAL(5,2),
    Class VARCHAR(10),
    Sec VARCHAR(5),
    Stream VARCHAR(50),
    DOB DATE
);

INSERT INTO Student VALUES
(1001, 'Surekha Joshi', 'Female', 82, '12', 'A', 'Science', '1998-03-08'),
(1002, 'MAAHI AGARWAL', 'Female', 56, '11', 'C', 'Commerce', '2008-11-23'),
(1003, 'Sanam Verma', 'Male', 59, '11', 'C', 'Commerce', '2006-06-29'),
(1004, 'Ronit Kumar', 'Male', 63, '11', 'C', 'Commerce', '1997-11-05'),
(1005, 'Dipesh Pulkit', 'Male', 78, '11', 'B', 'Science', '2003-09-14'),
(1006, 'JAHANVI Puri', 'Female', 60, '11', 'B', 'Commerce', '2008-11-07'),
(1007, 'Sanam Kumar', 'Male', 23, '12', 'F', 'Commerce', '1998-03-08'),
(1008, 'SAHIL SARAS', 'Male', 56, '11', 'C', 'Commerce', '2008-11-07'),
(1009, 'AKSHRA AGARWAL', 'Female', 72, '12', 'B', 'Commerce', '1996-10-01'),
(1010, 'STUTI MISHRA', 'Female', 39, '11', 'F', 'Science', '2008-11-23'),
(1011, 'HARSH AGARWAL', 'Male', 42, '11', 'C', 'Science', '1998-03-08'),
(1012, 'NIKUNJ AGARWAL', 'Male', 49, '12', 'C', 'Commerce', '1998-06-28'),
(1013, 'AKRITI SAXENA', 'Female', 89, '12', 'A', 'Science', '2008-11-23'),
(1014, 'TANI RASTOGI', 'Female', 82, '12', 'A', 'Science', '2008-11-23');

#Q 1 answers
#1. Write an SQL query to print all Worker details from the Worker table order by FIRST_NAME Ascending and DEPARTMENT Descending. 
SELECT * FROM Worker
ORDER BY FIRST_NAME ASC, DEPARTMENT DESC;
#2.Write an SQL query to print details for Workers with the first names  from the Worker table.“Vipul” and “Satish” 
SELECT * FROM Worker
WHERE FIRST_NAME IN ('Vipul', 'Satish');
#3. Write an SQL query to print details of the Workers whose FIRST_NAME ends with ‘h’ and contains six alphabets. 
SELECT * FROM Worker
WHERE FIRST_NAME LIKE '_____h';   
#4. Write an SQL query to print details of the Workers whose SALARY lies between 1. 
SELECT * FROM Worker
WHERE SALARY BETWEEN 1 AND 100000;
#5. Write an SQL query to fetch duplicate records having matching data in some fields of a table. 
SELECT column1, column2, COUNT(*)
FROM Worker
GROUP BY column1, column2
HAVING COUNT(*) > 1;
#6. Write an SQL query to show the top 6 records of a table. 
SELECT * FROM Worker
LIMIT 6;   

#7. Write an SQL query to fetch the departments that have less than five people in them. 
SELECT DEPARTMENT, COUNT(*) AS employee_count
FROM Worker
GROUP BY DEPARTMENT
HAVING COUNT(*) < 5;
#8. Write an SQL query to show all departments along with the number of people in there.
SELECT DEPARTMENT, COUNT(*) AS number_of_people
FROM Worker
GROUP BY DEPARTMENT; 
#9. Write an SQL query to print the name of employees having the highest salary in each department.
SELECT FIRST_NAME, LAST_NAME, SALARY, DEPARTMENT
FROM Worker w1
WHERE SALARY = (SELECT MAX(SALARY) FROM Worker w2 WHERE w2.DEPARTMENT = w1.DEPARTMENT);

# Q 2 answers
#1 To display all the records form STUDENT table. SELECT * FROM student ;  
SELECT * FROM student;
#2. To display any name and date of birth from the table STUDENT. SELECT StdName, DOB FROM student ;  
SELECT StdName, DOB FROM student;
#3. To display all students record where percentage is greater of equal to 80 FROM student table. sELECT * FROM student WHERE percentage >= 80;  
SELECT * FROM student
WHERE percentage >= 80;
#4. To display student name, stream and percentage where percentage of student is more than 80 SELECT StdName, Stream, Percentage WHERE percentage > 80;  
SELECT StdName, Stream, Percentage
FROM student
WHERE percentage > 80;
#5. To display all records of science students whose percentage is more than 75 form student table. SELECT * FORM student WHERE stream = ‘Science’ AND percentage > 75;
SELECT * FROM student
WHERE stream = 'Science' AND percentage > 75;