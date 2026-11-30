DROP TABLE NEWEMPLOYEES;

--Create a new table based on employees table
CREATE TABLE NEWEMPLOYEES AS
SELECT * FROM DBS211_EMPLOYEES
WHERE 1=0;


--Execute commands for autocommit and transaction permissions
SET AUTOCOMMIT OFF;
SET TRANSACTION READ WRITE;

--Enter data into table using a single command
INSERT ALL
    INTO NEWEMPLOYEES
    VALUES(100, 'Patel', 'Ralph', '22333', 'rpatel@mail.com', 1, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(101, 'Denis', 'Betty', '33444', 'bdenis@mail.com', 4, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(102, 'Biri', 'Ben', '44555', 'bbiri@mail.com', 2, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(103, 'Newman', 'Chad', '66777', 'cnewman@mail.com', 3, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(104, 'Ropeburn', 'Audrey', 77888, 'aropeburn@mail.com', 1, NULL, 'Sales Rep')
    
    SELECT * FROM DUAL;
    
SELECT * FROM NEWEMPLOYEES;

ROLLBACK;

COMMIT;

UPDATE NEWEMPLOYEES
    SET JOBTITLE='unknown';
    
SELECT *
FROM NEWEMPLOYEES
WHERE JOBTITLE='unknown';

SET TRANSACTION READ WRITE;

DELETE FROM NEWEMPLOYEES;

CREATE VIEW vwNewEmps AS
SELECT *
FROM NEWEMPLOYEES
ORDER BY LASTNAME, FIRSTNAME;

ROLLBACK;

SELECT * FROM vwNEWEMPS;

SELECT * FROM NEWEMPLOYEES;

SET TRANSACTION READ WRITE;

INSERT ALL
    INTO NEWEMPLOYEES
    VALUES(100, 'Patel', 'Ralph', '22333', 'rpatel@mail.com', 1, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(101, 'Denis', 'Betty', '33444', 'bdenis@mail.com', 4, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(102, 'Biri', 'Ben', '44555', 'bbiri@mail.com', 2, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(103, 'Newman', 'Chad', '66777', 'cnewman@mail.com', 3, NULL, 'Sales Rep')
    
    INTO NEWEMPLOYEES
    VALUES(104, 'Ropeburn', 'Audrey', 77888, 'aropeburn@mail.com', 1, NULL, 'Sales Rep')
    
    SELECT * FROM DUAL;
    
SAVEPOINT insertion;

UPDATE NEWEMPLOYEES
    SET JOBTITLE='unknown';
    
SELECT *
FROM NEWEMPLOYEES
WHERE JOBTITLE='unknown';

ROLLBACK TO SAVEPOINT insertion;

SELECT * FROM NEWEMPLOYEES;

ROLLBACK;

REVOKE ALL ON NEWEMPLOYEES FROM PUBLIC;

GRANT READ ON NEWEMPLOYEES TO DBS21199x99;

GRANT INSERT, UPDATE, DELETE ON NEWEMPLOYEES TO DBS21199x99;

REVOKE ALL ON NEWEMPLOYEES FROM DBS21199x99;

DROP VIEW vwNEWEMPS;
DROP TABLE NEWEMPLOYEES;
    