/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

--View the total number of customers, pets, groomers, and appointments in the system.
SELECT 
   (SELECT COUNT(*) FROM CUSTOMER) AS "Customers",
    (SELECT COUNT(*) FROM PET) AS "Pets",
    (SELECT COUNT(*) FROM GROOMER) AS "Groomers",
    (SELECT COUNT(*) FROM APPOINTMENT) AS "Appointments";