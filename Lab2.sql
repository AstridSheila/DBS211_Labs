SET AUTOCOMMIT ON;

--Create new table EMPLOYEE2 the same as DBS211_EMPLOYEES. Use single statement to create and copy values
CREATE TABLE EMPLOYEES2 AS
     SELECT * FROM DBS211_EMPLOYEES;
    
--ADD new column username to employees2 
ALTER TABLE EMPLOYEES2
    ADD username VARCHAR(20);
    
--Delete all data from employees2
DELETE FROM EMPLOYEES2;

--add new primary key to employees2 based on employeenumber
ALTER TABLE EMPLOYEES2
    ADD CONSTRAINT pk_employee PRIMARY KEY(EMPLOYEENUMBER);

--add foreign key based on reportsto that references employeenumber
ALTER TABLE EMPLOYEES2
    DROP CONSTRAINT fk_employee_reportsto;
ALTER TABLE EMPLOYEES2
    ADD CONSTRAINT fk_employee_reportsto FOREIGN KEY(REPORTSTO) REFERENCES EMPLOYEES2(EMPLOYEENUMBER) ON DELETE SET NULL;
 
--Reinsert all data from DBS211_employees using single statement   
INSERT INTO EMPLOYEES2(EMPLOYEENUMBER, LASTNAME, FIRSTNAME, EXTENSION, EMAIL, OFFICECODE, REPORTSTO, JOBTITLE)
    SELECT EMPLOYEENUMBER, LASTNAME, FIRSTNAME, EXTENSION, EMAIL, OFFICECODE, REPORTSTO, JOBTITLE
    FROM DBS211_EMPLOYEES;

--insert yourself into employees2
INSERT INTO EMPLOYEES2(EMPLOYEENUMBER, LASTNAME, FIRSTNAME, EXTENSION, EMAIL, OFFICECODE, REPORTSTO, JOBTITLE)
    VALUES(1703, 'Bailey', 'Astrid', 'x2222', 'snicholson2@myseneca.ca', 4, 1088, 'Cashier');

--create query that displays only your information   
SELECT * FROM EMPLOYEES2
    WHERE EMPLOYEENUMBER=1703;


--change your job title to head cashier
UPDATE EMPLOYEES2
    SET JOBTITLE='Head Cashier'
    WHERE EMPLOYEENUMBER=1703;
 
--create a new employee that reports to you   
INSERT INTO EMPLOYEES2(EMPLOYEENUMBER, LASTNAME, FIRSTNAME, EXTENSION, EMAIL, OFFICECODE, REPORTSTO, JOBTITLE)
    VALUES(1704, 'Zathey', 'Katrina', 'x3333', 'kzathey@myseneca.ca', 4, 1703, 'Cashier');

--try to delete your information. will not work as the new employee contains a child record to yours
DELETE FROM EMPLOYEES2
    WHERE EMPLOYEENUMBER=1703;

--delete new employee. once this is run, you can run the statement to delete yourself
DELETE FROM EMPLOYEES2
    WHERE EMPLOYEENUMBER=1704;
    
--reinsert yourself and new employee with a single statment. this time both report to 1088
INSERT ALL
    INTO EMPLOYEES2(EMPLOYEENUMBER, LASTNAME, FIRSTNAME, EXTENSION, EMAIL, OFFICECODE, REPORTSTO, JOBTITLE)
    VALUES(1703, 'Bailey', 'Astrid', 'x2222', 'snicholson2@myseneca.ca', 4, 1088, 'Cashier')
    
    INTO EMPLOYEES2(EMPLOYEENUMBER, LASTNAME, FIRSTNAME, EXTENSION, EMAIL, OFFICECODE, REPORTSTO, JOBTITLE)
    VALUES(1704, 'Zathey', 'Katrina', 'x3333', 'kzathey@myseneca.ca', 4, 1088, 'Cashier')
    
    SELECT * FROM DUAL;

SELECT * FROM EMPLOYEES2
ORDER BY EMPLOYEENUMBER DESC;

--delete yourself and new employee with one statement
DELETE FROM EMPLOYEES2
    WHERE EMPLOYEENUMBER IN(1703, 1704);

--update all employees to have an email based on their first initial and last name and seneca domain
UPDATE EMPLOYEES2
    SET EMAIL=LOWER(CONCAT((CONCAT(SUBSTR(FIRSTNAME, 1, 1), LASTNAME)), '@myseneca.ca'));

--delete all employees with office code 4. had to change fk to set null on delete
DELETE FROM EMPLOYEES2
    WHERE OFFICECODE=4;

--drop employees2 to end lab
DROP TABLE EMPLOYEES2;