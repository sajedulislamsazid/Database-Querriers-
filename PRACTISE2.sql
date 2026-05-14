-- CREATE DATABASE Student;

use student;
CREATE TABLE Student
(
   Roll CHAR(4) PRIMARY KEY,  
      Name VARCHAR(50) NOT NULL,  
      Email VARCHAR(60) UNIQUE,  
      Address VARCHAR(255),  
      Age INT CHECK(AGE>10)
);
 
      SELECT * FROM Student;
 
	 INSERT INTO Student(Roll, Name, Email, Address, Age)
VALUES('001', 'SAZID', 'isazidislam21@gmail.com', 'Mohammadpur', 22);

	 INSERT INTO Student(Roll, Name, Email, Address, Age)
VALUES('002', 'Shakir', 'shakir123@gmail.com', 'Jatrabari', 24);





--      CREATE TABLE Student
--      (
--           Roll CHAR(4),  
--            Name  VARCHAR(50) NOT  NULL,
--             Email VARCHAR(50),  
--              Address  VARCHAR(255),
--              Age INT,  
-- 			  PRIMARY KEY(Roll),  
-- 			   UNIQUE(Email),   
--                CHECK(Age>10)
--          );  
         
       --   Drop Table Student;


    CREATE TABLE Student  
     (
    Roll  CHAR(4),  
       Name  VARCHAR(50) NOT NULL,  
           Email VARCHAR(60),  
           Address VARCHAR(255),  
        Age  INT, 
           Constraint  pk_rule  PRIMARY KEY(Roll),
		  Constraint   pk_rule  UNIQUE(Email),
         Constraint    checking_rule  CHECK(Age>10)
             
   );  
	         
       CREATE TABLE  Library
       (
             BookName VARCHAR(50) PRIMARY KEY,
			  WhoHired_Roll CHAR(4),
              FOREIGN KEY   (whoHired_Roll) REFERENCES  Student(Roll)
   
          );

       
        
