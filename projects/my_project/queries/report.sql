/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

--View the total number of appointments per groomer.
SELECT GROOMER.groomer_name AS "Groomer",
    COUNT(APPOINTMENT.appointment_id) AS "Appointments"
FROM GROOMER
LEFT JOIN APPOINTMENT ON GROOMER.groomer_id = APPOINTMENT.groomer_id
GROUP BY GROOMER.groomer_id, GROOMER.groomer_name
ORDER BY COUNT(APPOINTMENT.appointment_id) DESC;