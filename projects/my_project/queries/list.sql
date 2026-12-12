/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

--Create a list of all grooming appointments
SELECT appointment_id AS id,
    appointment_date AS "Date",
    customer_name AS "Customer",
    pet_name AS "Pet",
    groomer_name AS "Groomer",
    service_name AS "Service",
    price AS "Price"
FROM appointment_details
ORDER BY appointment_date;

