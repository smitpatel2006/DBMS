USE SMIT_25030601003;
CREATE table student_mark
(
    SID INT,
    SName VARCHAR(25),
    Marks INT

)
INSERT INTO student_mark
VALUES
    (1,'JOHAN',90),
    (2,'MARTIN',80),
    (3,'CAROL',89),
    (4, 'Jack', 99),
    (5, 'Rose' ,88),
    (6, 'Mary' ,90)

---------


                    ---PART A
-- 1. Find the total number of students.
SELECT COUNT(SID) FROM student_mark
-- 2. Find the total marks scored by all students.
SELECT SUM(MARKS) FROM student_mark
-- 3. Find the average marks of all students.
SELECT AVG(Marks) FROM student_mark
-- 4. Find the minimum marks scored by any student.
SELECT MIN(Marks) FROM student_mark

-- 5. Find the maximum marks scored by any student.
SELECT MAX(Marks) FROM student_mark


                        ----PART B

CREATE TABLE EMPLOYEE1
(
  EID INT,
  ENAME VARCHAR(30),
  DEPARTMENT VARCHAR(30),
  SALARY INT ,
  JOININGDATE DATE,
  CITY VARCHAR(30)  
)                  

INSERT INTO EMPLOYEE1
VALUES
(101, 'Rahul',' Admin' ,56000, '01-Jan-90', 'Rajkot'),
(102 ,'Hardik', 'IT' ,18000, '25-Sep-90', 'Ahmedabad'),
(103, 'Bhavin','HR',  25000, '14-May-91', 'Baroda'),
(104 ,'Bhoomi' ,'Admin' ,39000 ,'08-Feb-91' ,'Rajkot'),
(105, 'Rohit', 'IT' ,17000,' 23-Jul-91','Jamnagar'),
(106, 'Priya' ,'IT', 9000, '18-Oct-90' ,'AhmedabaD'),
(107, 'Neha', 'HR', 34000, '25-Dec-91', 'Rajkot')



-- 1. Display the Highest, Lowest, Total, and Average salary of all employees & label the columns Maximum,
-- Minimum, Total_Sal and Average_Sal, respectively.
SELECT MAX(SALARY) AS MAXEMUM,MIN(SALARY) AS MINMUM,SUM(SALARY) AS TOTAL_SUM,AVG(SALARY) AS AVG_SALARY FROM EMPLOYEE1

-- 2. Find total number of employees of EMPLOYEE table.
SELECT COUNT(EID) FROM EMPLOYEE1
-- 3. Retrieve maximum salary from IT department.
SELECT MAX(SALARY) FROM EMPLOYEE1
WHERE DEPARTMENT='IT'
-- 4. Count total number of cities of employee without duplication.
SELECT COUNT(DISTINCT CITY)AS TOTAL_CITY FROM EMPLOYEE1

-- 5. Display city with the total number of employees belonging to each city.
SELECT CITY,COUNT(EID)FROM EMPLOYEE1 GROUP BY CITY

-- 6. Display city having more than one employee.
SELECT CITY FROM EMPLOYEE1 GROUP BY CITY HAVING COUNT(EID)>1

-- 7. Give total salary of each department of EMPLOYEE table.
SELECT  DEPARTMENT ,SUM(SALARY) FROM EMPLOYEE1 GROUP BY DEPARTMENT
-- 8. Give average salary of each department of EMPLOYEE table without displaying the respective
-- department name.
SELECT AVG(SALARY) FROM EMPLOYEE1
GROUP BY DEPARTMENT

-- 9. Give minimum salary of employee who belongs to Ahmedabad.
SELECT MIN(SALARY) AS MIN FROM EMPLOYEE1
WHERE CITY='AHMEDABAD'

-- 10. List the departments having total salaries more than 50000 and located in city Rajkot.
SELECT DEPARTMENT, SUM(SALARY) FROM EMPLOYEE1
WHERE CITY='RAJKOT'
GROUP BY DEPARTMENT
HAVING SUM(SALARY) > 50000
SELECT * from EMPLOYEE1


