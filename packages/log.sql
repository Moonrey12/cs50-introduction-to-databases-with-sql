
-- *** The Lost Letter ***

SELECT id, address, type
FROM addresses
WHERE address LIKE '%900 Somerville Avenue%'
     OR address LIKE '%2 Finnegan Street%';

-- Search for Varsha's address, accounting for possible spelling differences
SELECT id, address, type
FROM addresses
WHERE address LIKE '2 Finn%';

-- Find the package sent from Anneke to Varsha
SELECT id, contents, from_address_id, to_address_id
FROM packages
WHERE from_address_id = 432
AND to_address_id = 854;

-- TRack the delivery history of package 384
SELECT 
    scans.action,
    scans.timestamp,
    drivers.name AS driver,
    addresses.address,
    addresses.type
FROM scans
JOIN drivers
    ON scans.driver_id = drivers.id
JOIN addresses
    ON scans.address_id = addresses.id
Where scans.package_id = 384
ORDER BY scans.timestamp;

-- *** The Devious Delivery ***
-- Find packages containing something related to ducks.
-- Also inspect whether the sender address is missing.
SELECT id, contents, from_address_id, to_address_id
FROM packages
WHERE contents LIKE '%duck%';
-- Find the intended destination of package 5098.
SELECT id, address, type
FROM addresses
WHERE id = 50;
-- Track the delivery history of package 5098
SELECT 
    scans.action
    scans.timestamp,
    drivers.name AS driver,
    addresses.address,
    addresses.type
FROM scans
JOIN drivers
    ON scans.driver_id = drivers.id
JOIN addresses
    ON scans.address_id = addresses.id
WHERE scans.package_id = 5098
ORDER BY scans.timestamp;

-- *** The Forgotten Gift ***

