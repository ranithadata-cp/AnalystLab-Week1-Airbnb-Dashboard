use africa;-- 
select count(*)from listings;


SET SESSION sql_mode = '';

ALTER TABLE listings MODIFY COLUMN amenities LONGTEXT;

TRUNCATE TABLE listings;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Listings.csv'
INTO TABLE listings
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT count( *) FROM listings;
select count(*) from reviews;
