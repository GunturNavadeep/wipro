SQL> CREATE TABLE LODGE_DETAILS
  2  (
  3      LODGE_NAME VARCHAR2(30) PRIMARY KEY,
  4      LODGE_MANAGER VARCHAR2(30) NOT NULL,
  5      LODGE_ADDRESS VARCHAR2(30)
  6  );

Table created.

SQL> CREATE TABLE EMP_DETAILS
  2  (
  3      EMPNO NUMBER PRIMARY KEY,
  4      FIRST_NAME VARCHAR2(30) NOT NULL,
  5      LAST_NAME VARCHAR2(30) NOT NULL,
  6      LODGE_NAME VARCHAR2(30),
  7      CONSTRAINT FK_LODGE
  8      FOREIGN KEY(LODGE_NAME)
  9      REFERENCES LODGE_DETAILS(LODGE_NAME)
 10  );

Table created.

SQL> CREATE TABLE SKILL_DETAILS
  2  (
  3      SKILL VARCHAR2(30) PRIMARY KEY,
  4      SKILL_DESC VARCHAR2(30)
  5  );

Table created.

SQL> CREATE TABLE EMP_SKILL
  2  (
  3      EMPNO NUMBER,
  4      SKILL VARCHAR2(30),
  5      GRADE NUMBER(10),
  6      CONSTRAINT PK_EMP_SKILL PRIMARY KEY (EMPNO, SKILL),
  7      CONSTRAINT FK_EMP FOREIGN KEY (EMPNO)
  8          REFERENCES EMP_DETAILS(EMPNO),
  9      CONSTRAINT FK_SKILL FOREIGN KEY (SKILL)
 10          REFERENCES SKILL_DETAILS(SKILL)
 11  );

Table created.

SQL> INSERT INTO LODGE_DETAILS VALUES ('Jessy Lodge','Rajan','Rakesh Nagar');

1 row created.

SQL>
SQL> INSERT INTO LODGE_DETAILS VALUES ('Rajesh Lodge','Rajani','Anna Nagar');

1 row created.

SQL>
SQL> INSERT INTO LODGE_DETAILS VALUES ('Gooday Lodge','John','Sea Road');

1 row created.

SQL> INSERT INTO EMP_DETAILS VALUES (101,'James','Jackson','Rajesh Lodge');

1 row created.

SQL>
SQL> INSERT INTO EMP_DETAILS VALUES (102,'Kalpash','Raj','Gooday Lodge');

1 row created.

SQL>
SQL> INSERT INTO EMP_DETAILS VALUES (103,'Jasmine','Joy','Jessy Lodge');

1 row created.

SQL> INSERT INTO SKILL_DETAILS VALUES ('Oracle SQL','Oracle Corporation');

1 row created.

SQL>
SQL> INSERT INTO SKILL_DETAILS VALUES ('Dot Net','Microsoft');

1 row created.

SQL>
SQL> INSERT INTO SKILL_DETAILS VALUES ('Sybase','SAP Corporation');

1 row created.

SQL> INSERT INTO EMP_SKILL VALUES (101,'Oracle SQL',9);

1 row created.

SQL>
SQL> INSERT INTO EMP_SKILL VALUES (101,'Sybase',8);

1 row created.

SQL>
SQL> INSERT INTO EMP_SKILL VALUES (102,'Dot Net',9);

1 row created.

SQL>
SQL> INSERT INTO EMP_SKILL VALUES (103,'Oracle SQL',8);

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM LODGE_DETAILS;

LODGE_NAME                     LODGE_MANAGER
------------------------------ ------------------------------
LODGE_ADDRESS
------------------------------
Jessy Lodge                    Rajan
Rakesh Nagar

Rajesh Lodge                   Rajani
Anna Nagar

Gooday Lodge                   John
Sea Road


SQL>
SQL> SELECT * FROM EMP_DETAILS;

     EMPNO FIRST_NAME                     LAST_NAME
---------- ------------------------------ ------------------------------
LODGE_NAME
------------------------------
       101 James                          Jackson
Rajesh Lodge

       102 Kalpash                        Raj
Gooday Lodge

       103 Jasmine                        Joy
Jessy Lodge


SQL>
SQL> SELECT * FROM SKILL_DETAILS;

SKILL                          SKILL_DESC
------------------------------ ------------------------------
Oracle SQL                     Oracle Corporation
Dot Net                        Microsoft
Sybase                         SAP Corporation

SQL>
SQL> SELECT * FROM EMP_SKILL;

     EMPNO SKILL                               GRADE
---------- ------------------------------ ----------
       101 Oracle SQL                              9
       101 Sybase                                  8
       102 Dot Net                                 9
       103 Oracle SQL                              8

SQL> UPDATE EMP_DETAILS
  2  SET LODGE_NAME='Gooday Lodge'
  3  WHERE EMPNO=101;

1 row updated.

SQL> SELECT * FROM EMP_DETAILS;

     EMPNO FIRST_NAME                     LAST_NAME
---------- ------------------------------ ------------------------------
LODGE_NAME
------------------------------
       101 James                          Jackson
Gooday Lodge

       102 Kalpash                        Raj
Gooday Lodge

       103 Jasmine                        Joy
Jessy Lodge


SQL> DELETE FROM EMP_SKILL
  2  WHERE EMPNO=103;

1 row deleted.

SQL> DELETE FROM EMP_DETAILS
  2  WHERE EMPNO=103;

1 row deleted.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM EMP_DETAILS;

     EMPNO FIRST_NAME                     LAST_NAME
---------- ------------------------------ ------------------------------
LODGE_NAME
------------------------------
       101 James                          Jackson
Gooday Lodge

       102 Kalpash                        Raj
Gooday Lodge


SQL>
SQL> SELECT * FROM EMP_SKILL;

     EMPNO SKILL                               GRADE
---------- ------------------------------ ----------
       101 Oracle SQL                              9
       101 Sybase                                  8
       102 Dot Net                                 9

SQL>
SQL> SELECT E.*
  2  FROM EMP_DETAILS E
  3  JOIN EMP_SKILL ES
  4  ON E.EMPNO=ES.EMPNO
  5  WHERE UPPER(ES.SKILL)=UPPER('Sybase');

     EMPNO FIRST_NAME                     LAST_NAME
---------- ------------------------------ ------------------------------
LODGE_NAME
------------------------------
       101 James                          Jackson
Gooday Lodge


SQL> SELECT E.FIRST_NAME,
  2         ES.SKILL,
  3         L.LODGE_MANAGER
  4  FROM EMP_DETAILS E
  5  JOIN EMP_SKILL ES
  6  ON E.EMPNO=ES.EMPNO
  7  JOIN LODGE_DETAILS L
  8  ON E.LODGE_NAME=L.LODGE_NAME;

FIRST_NAME                     SKILL
------------------------------ ------------------------------
LODGE_MANAGER
------------------------------
James                          Oracle SQL
John

James                          Sybase
John

Kalpash                        Dot Net
John


SQL> SELECT COUNT(*) AS TOTAL_SKILLS
  2  FROM EMP_SKILL
  3  WHERE EMPNO=101;

TOTAL_SKILLS
------------
           2

SQL> SELECT E.FIRST_NAME
  2  FROM EMP_DETAILS E
  3  JOIN EMP_SKILL ES
  4  ON E.EMPNO=ES.EMPNO
  5  WHERE ES.SKILL='Oracle SQL';

FIRST_NAME
------------------------------
James

SQL> CREATE VIEW EMP_VIEW AS
  2  SELECT E.EMPNO,
  3         E.FIRST_NAME,
  4         ES.SKILL,
  5         L.LODGE_MANAGER
  6  FROM EMP_DETAILS E
  7  JOIN EMP_SKILL ES
  8  ON E.EMPNO = ES.EMPNO
  9  JOIN LODGE_DETAILS L
 10  ON E.LODGE_NAME = L.LODGE_NAME;

View created.

SQL> SELECT * FROM EMP_VIEW;

     EMPNO FIRST_NAME                     SKILL
---------- ------------------------------ ------------------------------
LODGE_MANAGER
------------------------------
       101 James                          Oracle SQL
John

       101 James                          Sybase
John

       102 Kalpash                        Dot Net
John


SQL> CREATE SYNONYM EMPV FOR EMP_VIEW;

Synonym created.

SQL> SELECT * FROM EMPV;

     EMPNO FIRST_NAME                     SKILL
---------- ------------------------------ ------------------------------
LODGE_MANAGER
------------------------------
       101 James                          Oracle SQL
John

       101 James                          Sybase
John

       102 Kalpash                        Dot Net
John


SQL> CREATE INDEX IDX_SKILL
  2  ON EMP_SKILL(SKILL);

Index created.

SQL> SELECT INDEX_NAME
  2  FROM USER_INDEXES
  3  WHERE TABLE_NAME='EMP_SKILL';

INDEX_NAME
--------------------------------------------------------------------------------
PK_EMP_SKILL
IDX_SKILL

SQL>