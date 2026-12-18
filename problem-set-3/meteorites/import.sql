-- 1. Remove existing tables when rebuilding
DROP TABLE IF EXISTS meteorites;
DROP TABLE IF EXISTS meteorites_temp;


-- 2. Create temporary table
CREATE TABLE meteorites_temp (
    name TEXT,
    id INTEGER,
    nametype TEXT,
    class TEXT,
    mass NUMERIC,
    discovery TEXT,
    year NUMERIC,
    lat REAL,
    long REAL
);


-- 3. Import CSV
.import --csv --skip 1 meteorites.csv meteorites_temp


-- 4. Convert empty values into NULL
UPDATE meteorites_temp
SET mass = NULL
WHERE mass = '';

UPDATE meteorites_temp
SET year = NULL
WHERE year = '';

UPDATE meteorites_temp
SET lat = NULL
WHERE lat = '';

UPDATE meteorites_temp
SET long = NULL
WHERE long = '';


-- 5. Round decimal values
UPDATE meteorites_temp
SET mass = ROUND(mass, 2)
WHERE mass IS NOT NULL;

UPDATE meteorites_temp
SET lat = ROUND(lat, 2)
WHERE lat IS NOT NULL;

UPDATE meteorites_temp
SET long = ROUND(long, 2)
WHERE long IS NOT NULL;


-- 6. Create final meteorites table
CREATE TABLE meteorites (
    id INTEGER PRIMARY KEY,
    name TEXT,
    class TEXT,
    mass NUMERIC,
    discovery TEXT,
    year INTEGER,
    lat REAL,
    long REAL
);


-- 7. Insert cleaned data
-- Exclude Relict meteorites
-- Sort oldest to newest, then alphabetically
-- Generate new IDs automatically
INSERT INTO meteorites (
    name,
    class,
    mass,
    discovery,
    year,
    lat,
    long
)
SELECT
    name,
    class,
    mass,
    discovery,
    year,
    lat,
    long
FROM meteorites_temp
WHERE nametype != 'Relict'
ORDER BY year ASC, name ASC;


-- 8. Remove temporary table
DROP TABLE meteorites_temp;