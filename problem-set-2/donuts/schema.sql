-- Enable foreign key enforcement
PRAGMA foreign_keys = ON;

-- Create ingredients table
CREATE TABLE IF NOT EXISTS ingredients (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    price_per_unit NUMERIC NOT NULL,
    unit TEXT NOT NULL
);

-- Create donuts table
CREATE TABLE IF NOT EXISTS donuts (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    gluten_free INTEGER NOT NULL CHECK (gluten_free IN (0, 1)),
    price NUMERIC NOT NULL CHECK (price >= 0)
);

-- Create donut_ingredients junction table
CREATE TABLE IF NOT EXISTS donut_ingredients (
    donut_id INTEGER NOT NULL,
    ingredient_id INTEGER NOT NULL,

    PRIMARY KEY (donut_id, ingredient_id),

    FOREIGN KEY (donut_id) REFERENCES donuts(id),
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(id)
);

-- Create customers table
CREATE TABLE IF NOT EXISTS customers (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL
);

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,

    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Create order_items junction table
CREATE TABLE IF NOT EXISTS order_items (
    order_id INTEGER NOT NULL,
    donut_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),

    PRIMARY KEY (order_id, donut_id),

    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (donut_id) REFERENCES donuts(id)
);