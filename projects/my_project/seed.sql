/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

--Create Records for customers, Groomers, Pets, and prices

--Create Records for Customers
INSERT INTO CUSTOMER VALUES
(1, 'Anna Apple', '209-000-0700', 'anna@example.com'),
(2, 'Becky Banana', '209-000-0701', 'becky@example.com'),
(3, 'Cathy Carrot', '209-000-0702', 'cathy@example.com'),
(4, 'Dean Dragonfruit', '209-000-0703', 'dean@example.com'),
(5, 'Erik Eggplant', '209-000-0704', 'erik@example.com'),
(6, 'Frank Fig', '209-000-0705', 'frank@example.com'),
(7, 'George Grape', '209-000-0706', 'george@example.com'),
(8, 'Henry Honeydew', '209-000-0707', 'henry@example.com'),
(9, 'Isabelle Iceberg', '209-000-0708', 'isabelle@example.com'),
(10, 'Jack Jackfruit', '209-000-0709', 'jack@example.com');

--Create Records for Pets
INSERT INTO PET VALUES
(1, 'Cake', 'Golden Retriever', 3),
(2, 'Pie', 'German Shepherd', 1),
(3, 'Cookie', 'Poodle', 2),
(4, 'Doughnut', 'Labrador', 5),
(5, 'Jello', 'Shih Tzu', 4),
(6, 'Soda', 'Husky', 7),
(7, 'Juice', 'Yorkie', 6),
(8, 'Milk', 'Corgi', 10),
(9, 'Water', 'Dachshund', 8),
(10, 'Tea', 'Maltese', 9);

--Create Records for Groomers
INSERT INTO GROOMER VALUES
(1, 'Sarah'),
(2, 'Samantha'),
(3, 'Samuel'),
(4, 'Sebastian'),
(5, 'Summer'),
(6, 'Santos'),
(7, 'Sylvia'),
(8, 'Stephine'),
(9, 'Sergio'),
(10, 'Seth');

--Create Records for Services
INSERT INTO SERVICE VALUES
(1, 'Bath', 35.00),
(2, 'Full Groom', 75.00),
(3, 'Nail Trim', 15.00),
(4, 'Ear Cleaning', 10.00),
(5, 'Teeth Cleaning', 15.00),
(6, 'Deshedding', 50.00),
(7, 'Haircut', 45.00),
(8, 'Paw Trim', 12.00),
(9, 'Flea Bath', 40.00),
(10, 'Deep Conditioning', 25.00);

--Create Records for Appointments
INSERT INTO APPOINTMENT VALUES
(1, '2026-12-01', 1, 1, 1),
(2, '2026-12-01', 2, 2, 6),
(3, '2026-12-02', 3, 3, 2),
(4, '2026-12-02', 4, 4, 4),
(5, '2026-12-03', 5, 5, 5),
(6, '2026-12-04', 6, 6, 3),
(7, '2026-12-05', 7, 7, 7),
(8, '2026-12-06', 8, 8, 8),
(9, '2026-12-07', 9, 9, 9),
(10, '2026-12-08', 10, 10, 10);