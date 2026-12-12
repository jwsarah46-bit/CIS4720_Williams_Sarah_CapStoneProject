/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

--CREATE TABLES: Customr, pet, groomer, services, appointment

--Create Customer Table
CREATE TABLE CUSTOMER (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    phone TEXT,
    email TEXT
);

--Create Pet Table
CREATE TABLE PET (
    pet_id INTEGER PRIMARY KEY,
    pet_name TEXT NOT NULL,
    Breed TEXT,
    customer_id INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id)
);

--Create Groomer Table
CREATE TABLE GROOMER (
    groomer_id INTEGER PRIMARY KEY,
    groomer_name TEXT NOT NULL
);

--Create Services Table
CREATE TABLE SERVICE (
    service_id INTEGER PRIMARY KEY,
    service_name TEXT NOT NULL,
    price REAL NOT NULL
);

--Create Appointment Table
CREATE TABLE APPOINTMENT (
    appointment_id INTEGER PRIMARY KEY,
    appointment_date TEXT NOT NULL,
    pet_id INTEGER NOT NULL,
    groomer_id INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    FOREIGN KEY (pet_id) REFERENCES PET(pet_id),
    FOREIGN KEY (groomer_id) REFERENCES GROOMER(groomer_id),
    FOREIGN KEY (service_id) REFERENCES SERVICE(service_id)
);

--Create a view to see appointment information for customers
CREATE VIEW appointment_details AS
SELECT APPOINTMENT.appointment_id,
    APPOINTMENT.appointment_date,
    CUSTOMER.customer_name,
    PET.pet_name,
    GROOMER.groomer_name,
    SERVICE.service_name,
    SERVICE.price
FROM APPOINTMENT
JOIN PET ON APPOINTMENT.pet_id = PET.pet_id
JOIN CUSTOMER ON PET.customer_id = CUSTOMER.customer_id 
JOIN GROOMER ON APPOINTMENT.groomer_id = GROOMER.groomer_id
JOIN SERVICE ON APPOINTMENT.service_id = SERVICE.service_id;

--Create parameter to ensure negative prices are not allowed for services
CREATE TRIGGER check_price
BEFORE INSERT ON SERVICE
FOR EACH ROW
WHEN NEW.price < 0
BEGIN

--do not allow for negative prices
    SELECT RAISE(ABORT, 'Price Cant Be Negative');
END;

-- Create parameter to prevent duplicate grooming appointments from being scheduled
CREATE TRIGGER check_appointment
BEFORE INSERT ON APPOINTMENT
FOR EACH ROW
WHEN EXISTS (
    SELECT 1
    FROM APPOINTMENT
    WHERE appointment_date = NEW.appointment_date
        AND pet_id = NEW.pet_id
        AND groomer_id = NEW.groomer_id
        AND service_id = NEW.service_id
)
BEGIN

-- do not allow for duplicate appointments 
    SELECT RAISE(ABORT, 'Appointment already exists');
END;