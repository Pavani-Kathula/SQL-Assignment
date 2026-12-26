SQL SPECIAL OPERATORS ASSIGNMENT
================================

Files in this ZIP
-----------------
1. SQL_Special_Operators_Assignment.sql
   - Creates the employees table.
   - Inserts all 8 employee records from the assignment.
   - Contains solutions for Questions 1 to 14.
   - Includes comments with expected results.

2. README.txt
   - Instructions for running the SQL script.
   - Explanation of the operators used.

HOW TO RUN IN MYSQL WORKBENCH
-----------------------------
1. Open MySQL Workbench and connect to your MySQL server.
2. Select the database where you want to run the assignment.
   If you do not have a database yet, run:
       CREATE DATABASE sql_assignment;
       USE sql_assignment;
3. Open the .sql file in Workbench (File > Open SQL Script).
4. Execute the script using the lightning-bolt button.
5. Read the result grid for each SELECT query.

IMPORTANT
---------
The script creates a table named employees. If that table already exists,
use another database or remove/rename the existing table before running
the CREATE TABLE statement. Do not run the INSERT statements repeatedly,
because emp_id is the primary key and duplicate IDs will cause an error.

GITHUB UPLOAD
-------------
For a code review, do not upload only the ZIP and expect GitHub to extract it.
Extract the ZIP on your computer, then upload the .sql file itself to the
repository using Add file > Upload files, and commit the changes.
You may also upload the ZIP as an additional backup.
