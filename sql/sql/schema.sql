
CREATE TABLE smartphones (
    phone_id INTEGER PRIMARY KEY,
    phone_brand TEXT NOT NULL,
    phone_model TEXT NOT NULL,
    ram INTEGER,
    storage INTEGER,
    battery INTEGER,
    display_size REAL,
    os_type TEXT
);

CREATE TABLE stores (
    store_id INTEGER PRIMARY KEY,
    store_name TEXT NOT NULL UNIQUE
);

CREATE TABLE price_listings (
    listing_id INTEGER PRIMARY KEY,
    phone_id INTEGER NOT NULL,
    store_id INTEGER NOT NULL,
    price_usd REAL NOT NULL CHECK (price_usd > 0),
    FOREIGN KEY (phone_id) REFERENCES smartphones(phone_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);
