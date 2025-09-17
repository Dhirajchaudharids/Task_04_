# Task_04_
Database Setup:
I first created a new database called rbac_demo and a sample table employees with some initial records. The table contained Indian names like Rahul Sharma, Priya Verma, and Amit Patel to make the demo more realistic.

Role Creation:
Using the CREATE ROLE command, I defined three roles:

Admin → full control over the database.

Editor → allowed to read, insert, and update records.

Viewer → allowed to only view (SELECT) data.

Granting Privileges:
I used the GRANT statement to assign specific privileges to each role. For example, Admin was given ALL PRIVILEGES, Editor was given SELECT, INSERT, UPDATE, and Viewer was given only SELECT.

User Creation and Role Assignment:
Next, I created three users (rahul, priya, and amit) with secure passwords. I then assigned each user to one of the roles using the GRANT <role> TO <user> command. I also set their default roles so they automatically get the correct permissions when logging in.
