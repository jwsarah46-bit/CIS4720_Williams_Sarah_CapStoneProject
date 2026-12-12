/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- View information about a specific grooming appointment.
SELECT appointment_id AS id,
    appointment_date AS "Date",
    customer_name AS "Customer",
    pet_name AS "Pet",
    groomer_name AS "Groomer",
    service_name AS "Service",
    price AS "Price"
FROM appointment_details
WHERE appointment_id = :id;