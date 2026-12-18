SELECT * FROM DEPARTMENTS
SELECT * FROM STUDENTS 
SELECT * FROM TEACHERS
--Q6. [Medium] For the college magazine, show each department's DeptCode, DeptName, and how many years
--     old the department is in 2026, in a column called YearsOld.
--     Table: Departments

SELECT DEPTCODE , DEPTNAME,  2026 - ESTABLISHEDYEAR  AS YEARSOLD FROM DEPARTMENTS

-- Q7. [Medium] The attendance register lists names as LastName, a comma, then FirstName
--     (for example: Sharma, Rahul). Show every student's name this way in a column called RegisterName.
--     Table: Students					   
SELECT LASTNAME+', '+FIRSTNAME AS REGISTERNAME FROM STUDENTS


-- Q8. [Complex] HR is planning a 10% raise. Show each teacher's FirstName, current Salary, the raise amount
--     in a column called Raise, and the salary after the raise in a column called NewSalary.
--     Table: Teachers

SELECT FIRSTNAME,SALARY, (SALARY * 1.10) - SALARY AS RAISE , SALARY * 1.10 AS NEWSALARY FROM TEACHERS

-- Q9. [Complex] Every student needs an ID card code like STU-1001 (the text STU- followed by the StudentId).
--     Show StudentId, FirstName and the code in a column called IdCardCode.
--     First try it with + and read the error message. Then use CONCAT.
--     Table: Students

SELECT STUDENTID,FIRSTNAME,  CONCAT('STU-', STUDENTID) AS IDCARDCODE FROM STUDENTS 


-- Q10. [Complex] The office wants a phone list of students in the form  Faizan: 6542606599.
--      Build it twice: once with + in a column called PhoneList1, and once with CONCAT
--      in a column called PhoneList2. Look at students who have no phone number.
--      What is different between the two columns, and why?
--      Table: Students

SELECT FIRSTNAME +':'+ PHONE AS PHONELIST1 FROM STUDENTS -- THIS SHOWS NULL IF ONE COLUMN CONTAN NULL 

SELECT * FROM STUDENTS 
SELECT CONCAT(FIRSTNAME +':', PHONE) AS PHONELIST2 FROM STUDENTS  -- THIS SHOWS ONE COLUMN IF IT IS NOT NULL


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show every column of the Teachers table.
--      Table: Teachers
SELECT * FROM TEACHERS


-- HW2. [Simple] The transport office needs each student's FirstName, LastName, City and State.
--      Table: Students
SELECT FIRSTNAME , LASTNAME , CITY , STATE FROM STUDENTS


-- HW3. [Simple] Show each department's DeptName and the Block it is located in.
--      Table: Departments
SELECT DEPTNAME ,BLOCK FROM DEPARTMENTS 


-- HW4. [Simple] Show each student's StudentId, FirstName, AdmissionYear and AdmissionType.
--      Table: Students
SELECT STUDENTID , FIRSTNAME , ADMISSIONYEAR , ADMISSIONTYPE FROM STUDENTS



-- HW5. [Simple] Show each teacher's FirstName and Phone. Display the Phone column with the heading [Contact Number].
--      Table: Teachers
SELECT FIRSTNAME , PHONE AS [CONTACT NUMBER] FROM TEACHERS


-- HW6. [Medium] Fees are paid in two equal parts, one per semester. Show each student's FirstName, FeesPaid,
--      and the amount per semester in a column called FeesPerSemester.
--      Table: Students
SELECT FIRSTNAME,FEESPAID,FEESPAID/2 AS FEESPERSEMESTER FROM STUDENTS


-- HW7. [Medium] Show each teacher's FirstName, ExperienceYears, and their experience in months
--      in a column called ExperienceMonths.
--      Table: Teachers

SELECT FIRSTNAME, EXPERIENCEYEARS ,EXPERIENCEYEARS*12 AS ExperienceMonths FROM TEACHERS


-- HW8. [Medium] A BE degree takes 4 years. Show each student's FirstName, AdmissionYear, and the year
--      they are expected to graduate in a column called GraduationYear.
--      Table: Students
SELECT FIRSTNAME , ADMISSIONYEAR , ADMISSIONYEAR + 4 AS GraduationYear FROM STUDENTS


-- HW9. [Medium] Show each teacher's full name (first name, a space, last name) in one column called
--      TeacherName, along with their Designation.
--      Table: Teachers
SELECT FIRSTNAME +' '+  LASTNAME AS TEACHERNAME , DESIGNATION FROM TEACHERS


-- HW10. [Medium] For the notice board, show every department in one column called Department,
--       in the form  CSE - Computer Science and Engineering.
--       Table: Departments

SELECT DEPTCODE +'-' + DEPTNAME AS  DEPARTMENT FROM DEPARTMENTS


-- HW11. [Medium] Show each student's FirstName and LastName, and one column called Location
--       in the form  Mysuru, Karnataka.
--       Table: Students
SELECT FIRSTNAME , LASTNAME , CITY+ ','+STATE AS LOCATION FROM STUDENTS


-- HW12. [Medium] A month has 26 working days. Show each teacher's FirstName, monthly Salary, and the
--       salary per working day in a column called DailySalary.
--       Table: Teachers
SELECT FIRSTNAME , SALARY , SALARY / 26 AS DailySalary FROM TEACHERS


-- HW13. [Medium] House rent allowance (HRA) is 20% of the monthly salary. Show each teacher's FirstName,
--       Salary, the HRA amount in a column called HRA, and Salary plus HRA in a column called GrossSalary.
--       Table: Teachers
SELECT FIRSTNAME, SALARY ,(SALARY * 1.20 ) - SALARY AS HRA,SALARY * 1.20 AS GrossSalary FROM TEACHERS


-- HW14. [Medium] Next year every student gets a 10% fee concession. Show each student's FirstName,
--       FeesPaid this year, and the fee after the concession in a column called NextYearFees.
--       Table: Students
SELECT FIRSTNAME , FEESPAID, FEESPAID * 0.90 AS NextYearFees FROM STUDENTS


-- HW15. [Medium] Show each student's FirstName, LastName and Email with the headings
--       [First Name], [Last Name] and [Email ID].
--       Table: Students
SELECT FIRSTNAME AS [First Name], LASTNAME AS [Last Name],EMAIL AS [Email ID] FROM STUDENTS


-- HW16. [Complex] Make an email "To" line for every teacher in the form
--       Lakshmi Iyer <lakshmi.iyer@faculty.example.edu>  in a column called EmailTo.
--       Table: Teachers
SELECT FIRSTNAME + ' '+ LASTNAME +' <'+EMAIL+'>' AS EMAILTO FROM TEACHERS


-- HW17. [Complex] Convert CGPA to a percentage with the formula  (CGPA - 0.75) x 10.
--       Show each student's FirstName, CGPA and the result in a column called Percentage.
--       Why is Percentage empty (NULL) for some students?
--       Table: Students
SELECT FIRSTNAME,CGPA ,(CGPA - 0.75) * 10 AS Percentage FROM STUDENTS
SELECT * FROM STUDENTS


-- HW18. [Complex] Every teacher needs a staff code like T-101 (the text T- followed by the TeacherId).
--       Show TeacherId, FirstName and the code in a column called StaffCode.
--       Table: Teachers
SELECT TEACHERID,FIRSTNAME, CONCAT('T-',TEACHERID) AS STAFFCODE FROM TEACHERS 


-- HW19. [Complex] Write one sentence per teacher in a column called JoiningInfo, like:
--       Lakshmi Iyer joined on 2001-08-01
--       Table: Teachers
SELECT CONCAT(FIRSTNAME,+ ' '+LASTNAME,' JOINED ON ',JOININGDATE )  AS JOININGINFO FROM TEACHERS



-- HW20. [Complex] Make a one-line summary for every student in a column called Summary, like:
--       Faizan Gupta - 2023 batch - CGPA 8.42
--       (First-year students have no CGPA yet, so nothing will appear after the word CGPA for them.)
--       Table: Students
SELECT  CONCAT(FIRSTNAME,' ',LASTNAME ,' - ',ADMISSIONYEAR ,' BATCH - CGPA ',' ' ,CGPA)     AS SUMMARY FROM STUDENTS
