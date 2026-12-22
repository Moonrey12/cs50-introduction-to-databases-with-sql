-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(128) NOT NULL,

    PRIMARY KEY (id),
    UNIQUE (username)
) ENGINE=InnoDB;


-- Create schools table
CREATE TABLE IF NOT EXISTS schools (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    type ENUM('Primary', 'Secondary', 'Higher Education') NOT NULL,
    location VARCHAR(255) NOT NULL,
    year_founded SMALLINT UNSIGNED NOT NULL,

    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- Create companies table
CREATE TABLE IF NOT EXISTS companies (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    industry ENUM('Technology', 'Education', 'Business') NOT NULL,
    location VARCHAR(255) NOT NULL,

    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- Create connections table
CREATE TABLE IF NOT EXISTS connections (
    user_id INT UNSIGNED NOT NULL,
    friend_id INT UNSIGNED NOT NULL,

    PRIMARY KEY (user_id, friend_id),

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (friend_id) REFERENCES users(id),

    CHECK (user_id < friend_id)
) ENGINE=InnoDB;

-- Create education table
CREATE TABLE IF NOT EXISTS education (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id INT UNSIGNED NOT NULL,
    school_id INT UNSIGNED NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE DEFAULT NULL,
    degree VARCHAR(50) NOT NULL,

    PRIMARY KEY (id),

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE=InnoDB;


-- Create employment table
CREATE TABLE IF NOT EXISTS employment (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id INT UNSIGNED NOT NULL,
    company_id INT UNSIGNED NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE DEFAULT NULL,
    title VARCHAR(100) NOT NULL,

    PRIMARY KEY (id),

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (company_id) REFERENCES companies(id)
) ENGINE=InnoDB;