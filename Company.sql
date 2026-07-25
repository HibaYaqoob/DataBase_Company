-- 1. Create and select the database
CREATE DATABASE COMPANY;
GO

USE COMPANY;
GO

-- 2. Create EMPLOYEE table first
CREATE TABLE EMPLOYEE (
    Fname       VARCHAR(15)     NOT NULL,
    Minit       CHAR(1),
    Lname       VARCHAR(15)     NOT NULL,
    Ssn         CHAR(9)         NOT NULL,
    Bdate       DATE,
    Address     VARCHAR(50),
    Sex         CHAR(1),
    Salary      DECIMAL(10, 2),
    Super_ssn   CHAR(9),
    Dno         INT,
    CONSTRAINT PK_EMPLOYEE PRIMARY KEY (Ssn),
    CONSTRAINT FK_EMP_SUPERVISOR FOREIGN KEY (Super_ssn) 
        REFERENCES EMPLOYEE(Ssn) 
        ON DELETE NO ACTION 
        ON UPDATE NO ACTION
);
GO

-- 3. Create DEPARTMENT table
CREATE TABLE DEPARTMENT (
    Dname           VARCHAR(25)     NOT NULL UNIQUE,
    Dnumber         INT             NOT NULL,
    Mgr_ssn         CHAR(9),
    Mgr_start_date  DATE,
    CONSTRAINT PK_DEPARTMENT PRIMARY KEY (Dnumber),
    CONSTRAINT FK_DEPT_MGR FOREIGN KEY (Mgr_ssn) 
        REFERENCES EMPLOYEE(Ssn) 
        ON DELETE SET NULL 
        ON UPDATE CASCADE
);
GO

-- 4. Add foreign key from EMPLOYEE to DEPARTMENT
ALTER TABLE EMPLOYEE
    ADD CONSTRAINT FK_EMP_DEPT FOREIGN KEY (Dno) 
        REFERENCES DEPARTMENT(Dnumber) 
        ON DELETE SET NULL 
        ON UPDATE CASCADE;
GO

-- 5. Create DEPT_LOCATIONS table
CREATE TABLE DEPT_LOCATIONS (
    Dnumber     INT             NOT NULL,
    Dlocation   VARCHAR(25)     NOT NULL,
    CONSTRAINT PK_DEPT_LOCATIONS PRIMARY KEY (Dnumber, Dlocation),
    CONSTRAINT FK_DEPT_LOC_DEPT FOREIGN KEY (Dnumber) 
        REFERENCES DEPARTMENT(Dnumber) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO

-- 6. Create PROJECT table
CREATE TABLE PROJECT (
    Pname       VARCHAR(25)     NOT NULL,
    Pnumber     INT             NOT NULL,
    Plocation   VARCHAR(25),
    Dnum        INT             NOT NULL,
    CONSTRAINT PK_PROJECT PRIMARY KEY (Pnumber),
    CONSTRAINT FK_PROJECT_DEPT FOREIGN KEY (Dnum) 
        REFERENCES DEPARTMENT(Dnumber) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO

-- 7. Create WORKS_ON table
CREATE TABLE WORKS_ON (
    Essn        CHAR(9)         NOT NULL,
    Pno         INT             NOT NULL,
    Hours       DECIMAL(3, 1),
    CONSTRAINT PK_WORKS_ON PRIMARY KEY (Essn, Pno),
    CONSTRAINT FK_WORKS_ON_EMP FOREIGN KEY (Essn) 
        REFERENCES EMPLOYEE(Ssn) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    CONSTRAINT FK_WORKS_ON_PROJECT FOREIGN KEY (Pno) 
        REFERENCES PROJECT(Pnumber) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO

-- 8. Create DEPENDENT table
CREATE TABLE DEPENDENT (
    Essn            CHAR(9)         NOT NULL,
    Dependent_name  VARCHAR(25)     NOT NULL,
    Sex             CHAR(1),
    Bdate           DATE,
    Relationship    VARCHAR(25),
    CONSTRAINT PK_DEPENDENT PRIMARY KEY (Essn, Dependent_name),
    CONSTRAINT FK_DEPENDENT_EMP FOREIGN KEY (Essn) 
        REFERENCES EMPLOYEE(Ssn) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);
GO