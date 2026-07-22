CREATE TABLE Hospital(
Hospital_Name VARCHAR(100),
Location VARCHAR(50),	
Department VARCHAR(50),	
Doctors_Count INT,	
Patients_Count INT,	
Admission_Date DATE,
Discharge_Date DATE,
Medical_Expenses NUMERIC(10,2)
);
SELECT*FROM Hospital;
COPY Hospital(Book_ID, Title, Author, Genre, Published_YEAR, Price, Sto)
FROM 'C:\Users\hp\Downloads\Books.csv'
CSV HEADER;
--QUERIES--
--1-Total no of patients across all hospital--
SELECT COUNT(patients_count) AS TOTAL_PATIENTS
FROM Hospital;

--2-Retrieve the average count of doctors available in each department--
SELECT AVG(doctors_count) AS Average_doctors 
FROM Hospital
GROUP BY hospital_name;

--3-top 3 hospital departments that have the highest no of patients--
SELECT Department, SUM(patients_count) AS TOTAL_PATIENTS 
FROM Hospital 
GROUP BY department
ORDER BY TOTAL_PATIENTS DESC
LIMIT 3;

--4-identify hospital that have highstmdical expenses--
SELECT SUM(medical_expenses) AS TOTAL_MEDICAL_EXPENSES
FROM Hospital
GROUP BY hospital_name
ORDER BY TOTAL_MEDICAL_EXPENSES DESC
LIMIT 1;

--5-Calculate the average medical expenses per day for each hospital--
SELECT AVG(medical_expenses) AS AVERAGE_MEDICAL_EXPENSES
FROM Hospital
GROUP BY hospital_name;

--6-patient with the longest stay By calculating the difference between discharge date and admssion date--
SELECT hospital_name, department,
admission_date, discharge_date,
(discharge_date-admission_date) AS stay_days
FROM Hospital
ORDER BY stay_days DESC
LIMIT 1;

--7-count total no of patients treated in each city--
SELECT SUM (patients_count) AS TOTAL_PATIENTS
FROM Hospital
GROUP BY location;
ORDER BY TOTAL_PATIENT DESC;

--8-average no of dyas patients spend in each department--
SELECT department,
AVG(discharge_date-admission_date) AS average_stay_days
FROM Hospital
GROUP BY department;

--9-department with lowest no of patients--
SELECT department,
SUM(patients_count) AS Total_patients
FROM Hospital
GROUP BY department
ORDER BY Total_patients ASC
LIMIT 1;

--10-Monthly medical expenses report-
SELECT
EXTRACT(month from admission_date) AS Month,
SUM(medical_expenses) AS total_medical_expenses
FROM Hospital
GROUP BY TO_CHAR(admission_date, 'month'),
EXTRACT (MONTH FROM admission_date)
ORDER BY EXTRACT(MONTH FROM admission_date);


 


