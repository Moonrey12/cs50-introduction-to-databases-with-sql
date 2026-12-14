-- Enable foreign key enforcement
PRAGMA foreign_keys = ON;


-- =========================================
-- 1. PASSENGERS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS passengers (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    age INTEGER NOT NULL
);


-- =========================================
-- 2. AIRLINES TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS airlines (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);


-- =========================================
-- 3. CONCOURSES TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS concourses (
    id INTEGER PRIMARY KEY,
    code TEXT NOT NULL UNIQUE,
    CHECK (code IN ('A', 'B', 'C', 'D', 'E', 'F', 'T'))
);


-- =========================================
-- 4. AIRLINE_CONCOURSES TABLE
-- Junction table for many-to-many relationship
-- =========================================

CREATE TABLE IF NOT EXISTS airline_concourses (
    airline_id INTEGER NOT NULL,
    concourse_id INTEGER NOT NULL,

    PRIMARY KEY (airline_id, concourse_id),

    FOREIGN KEY (airline_id) REFERENCES airlines(id),
    FOREIGN KEY (concourse_id) REFERENCES concourses(id)
);


-- =========================================
-- 5. FLIGHTS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS flights (
    id INTEGER PRIMARY KEY,
    flight_number TEXT NOT NULL,
    airline_id INTEGER NOT NULL,
    origin TEXT NOT NULL,
    destination TEXT NOT NULL,
    departure_datetime TEXT NOT NULL,
    arrival_datetime TEXT NOT NULL,

    FOREIGN KEY (airline_id) REFERENCES airlines(id)
);


-- =========================================
-- 6. CHECK_INS TABLE
-- =========================================

CREATE TABLE IF NOT EXISTS check_ins (
    id INTEGER PRIMARY KEY,
    passenger_id INTEGER NOT NULL,
    flight_id INTEGER NOT NULL,
    checkin_datetime TEXT NOT NULL,

    FOREIGN KEY (passenger_id) REFERENCES passengers(id),
    FOREIGN KEY (flight_id) REFERENCES flights(id)
);