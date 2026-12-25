SELECT * FROM messy_employee_dataset; -- correct
SET SQL_SAFE_UPDATES = 0;

SELECT COUNT(*) AS total_rows
FROM messy_employee_dataset;

UPDATE messy_employee_dataset
SET Age = 'NA'
WHERE Age = '';
-- updates blank Age to NA

UPDATE messy_employee_dataset
SET Join_Date = DATE_FORMAT(str_to_date(Join_Date, '%m/%d/%Y'), '%d/%m/%Y')
WHERE str_to_date(Join_Date, '%m/%d/%Y') IS NOT NULL;







