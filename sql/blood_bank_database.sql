-- Creating the blood donation database
CREATE DATABASE blood_donation;
USE blood_donation;

-- Create table donor_details to store donor information
CREATE TABLE donor_details (
    donor_id INT AUTO_INCREMENT NOT NULL,
    donor_name VARCHAR(50) NOT NULL,
    donor_number VARCHAR(15) NOT NULL, -- Expanded length for international numbers
    donor_email VARCHAR(50), -- Changed "donor_mail" to match your script
    donor_age INT NOT NULL CHECK (donor_age >= 18), -- Validates age is 18 or above
    donor_gender ENUM('Male', 'Female') NOT NULL, -- Limits gender values to 'Male' or 'Female'
    donor_blood VARCHAR(5) NOT NULL, -- Typically, blood groups are represented with short strings
    donor_address VARCHAR(255) NOT NULL, -- Increased length for longer addresses
    PRIMARY KEY (donor_id)
);

-- Create table admin_info to store admin information
CREATE TABLE admin_info (
    admin_id INT(10) NOT NULL UNIQUE AUTO_INCREMENT,
    admin_name VARCHAR(50) NOT NULL,
    admin_username VARCHAR(50) NOT NULL UNIQUE,
    admin_password VARCHAR(50) NOT NULL,
    PRIMARY KEY(admin_id)
);

-- Insert admin data into admin_info table
INSERT INTO admin_info(admin_name, admin_username, admin_password)
VALUES("Varun", "varunsardana004", "123");

-- Create table blood to store blood group information
CREATE TABLE blood (
    blood_id INT AUTO_INCREMENT NOT NULL,
    blood_group VARCHAR(10) NOT NULL,
    PRIMARY KEY(blood_id)
);

-- Insert blood group data
INSERT INTO blood(blood_group)
VALUES("B+"), ("B-"), ("A+"), ("O+"), ("O-"), ("A-"), ("AB+"), ("AB-");

-- Create table pages to store pages' information
CREATE TABLE pages (
    page_id INT NOT NULL AUTO_INCREMENT UNIQUE,
    page_name VARCHAR(255) NOT NULL,
    page_type VARCHAR(255) NOT NULL,
    page_data LONGTEXT NOT NULL
);
ALTER TABLE pages
MODIFY COLUMN page_type VARCHAR(50) UNIQUE;

-- Create table contact_info to store site contact information
CREATE TABLE contact_info (
    contact_id INT AUTO_INCREMENT NOT NULL,
    contact_address VARCHAR(100) NOT NULL,
    contact_mail VARCHAR(50) NOT NULL,
    contact_phone VARCHAR(100) NOT NULL,
    PRIMARY KEY(contact_id)
);

-- Insert site contact info
INSERT INTO contact_info(contact_address, contact_mail, contact_phone)
VALUES("Hisar, Haryana(125001)", "bloodbank@gmail.com", "7056550477");

-- Insert pages data
INSERT INTO pages (page_id, page_name, page_type, page_data) VALUES
(2, 'Why Become Donor', 'donor', '<span style="color: rgb(0, 0, 0); font-family: "Open Sans", Arial, sans-serif; font-size: 14px; text-align: justify;">Blood is the most precious gift that anyone can give to another person — the gift of life. A decision to donate your blood can save a life, or even several if your blood is separated into its components — red cells, platelets and plasma — which can be used individually for patients with specific conditions. Safe blood saves lives and improves health. Blood transfusion is needed for: ... </span>'),
(3, 'About Us ', 'aboutus', '<span style="color: rgb(0, 0, 0); font-family: "Open Sans", Arial, sans-serif; text-align: justify;">Blood bank is a place where blood bag that is collected from blood donation events is stored in one place...</span>');

-- Create table contact_query to store queries
CREATE TABLE contact_query (
    query_id INT AUTO_INCREMENT NOT NULL,
    query_name VARCHAR(100) NOT NULL,
    query_mail VARCHAR(120) NOT NULL,
    query_number CHAR(11) NOT NULL,
    query_message LONGTEXT NOT NULL,
    query_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    query_status INT(11) DEFAULT NULL,
    PRIMARY KEY(query_id)
);
ALTER TABLE contact_query MODIFY COLUMN query_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

-- Insert query data
INSERT INTO contact_query (query_name, query_mail, query_number, query_message)
VALUES ("Anuj", "anuj@gmail.com", "9923471025", "I need O+ Blood.");

-- Update query status
UPDATE contact_query SET query_status="1" WHERE query_id="1";

-- Create table query_stat to store query statuses
CREATE TABLE query_stat (
    id INT NOT NULL UNIQUE,
    query_type VARCHAR(45) NOT NULL,
    PRIMARY KEY(id)
);

-- Insert query statuses
INSERT INTO query_stat(id, query_type)
VALUES('1', "Read"),
       ('2', "Pending");

-- Create table edit_donor to store previous donor data before updates
CREATE TABLE edit_donor (
    edit_id INT AUTO_INCREMENT NOT NULL,
    donor_id INT NOT NULL,           -- This will link to the donor's original ID
    donor_name VARCHAR(50) NOT NULL, -- Old name of the donor
    donor_number VARCHAR(15) NOT NULL, -- Old contact number
    donor_email VARCHAR(50),        -- Old email address
    donor_age INT NOT NULL,         -- Old age
    donor_gender ENUM('Male', 'Female') NOT NULL,  -- Old gender
    donor_blood VARCHAR(5) NOT NULL, -- Old blood type
    donor_address VARCHAR(255) NOT NULL,  -- Old address
    edit_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,  -- Timestamp of the edit
    PRIMARY KEY(edit_id),
    FOREIGN KEY(donor_id) REFERENCES donor_details(donor_id) -- Reference the donor's ID
);
