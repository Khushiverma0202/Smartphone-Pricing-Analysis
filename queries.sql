
-- Query 1: Display all stores

SELECT * FROM stores;


-- Query 2: Top 10 expensive listings

SELECT listing_id, price_usd
FROM price_listings
ORDER BY price_usd DESC
LIMIT 10;


-- Query 3: Filter using AND

SELECT phone_model, ram, storage
FROM smartphones
WHERE ram >= 8 AND storage >= 256;


-- Query 4: Filter using OR

SELECT phone_model, phone_brand
FROM smartphones
WHERE phone_brand = 'samsung'
OR phone_brand = 'apple';


-- Query 5: Using IN

SELECT phone_model, phone_brand
FROM smartphones
WHERE phone_brand IN ('samsung', 'apple', 'xiaomi');


-- Query 6: Using BETWEEN

SELECT listing_id, price_usd
FROM price_listings
WHERE price_usd BETWEEN 200 AND 500;


-- Query 7: Using LIKE

SELECT phone_model, phone_brand
FROM smartphones
WHERE phone_model LIKE '%Galaxy%';


-- Query 8: Missing values

SELECT phone_model, ram, storage
FROM smartphones
WHERE ram IS NULL OR storage IS NULL;


-- Query 9: COALESCE

SELECT phone_model,
       COALESCE(os_type, 'Not Available') AS operating_system
FROM smartphones;


-- Query 10: Aggregation functions

SELECT COUNT(*) AS total_listings,
       SUM(price_usd) AS total_listed_price,
       ROUND(AVG(price_usd), 2) AS average_price,
       MIN(price_usd) AS minimum_price,
       MAX(price_usd) AS maximum_price
FROM price_listings;


-- Query 11: Price segmentation

SELECT listing_id, price_usd,
       CASE
           WHEN price_usd < 200 THEN 'Budget'
           WHEN price_usd <= 500 THEN 'Mid-Range'
           ELSE 'Premium'
       END AS price_segment
FROM price_listings;


-- Query 12: GROUP BY

SELECT phone_brand,
       COUNT(*) AS total_devices
FROM smartphones
GROUP BY phone_brand;


-- Query 13: HAVING

SELECT phone_brand,
       COUNT(*) AS total_devices
FROM smartphones
GROUP BY phone_brand
HAVING COUNT(*) >= 10;


-- Query 14: INNER JOIN

SELECT smartphones.phone_model,
       price_listings.price_usd
FROM smartphones
INNER JOIN price_listings
ON smartphones.phone_id = price_listings.phone_id;


-- Query 15: LEFT JOIN

SELECT smartphones.phone_model,
       price_listings.price_usd
FROM smartphones
LEFT JOIN price_listings
ON smartphones.phone_id = price_listings.phone_id;


-- Query 16: Brand-wise pricing analysis

SELECT smartphones.phone_brand,
       COUNT(*) AS total_listings,
       ROUND(AVG(price_listings.price_usd), 2)
       AS average_price
FROM smartphones
INNER JOIN price_listings
ON smartphones.phone_id = price_listings.phone_id
GROUP BY smartphones.phone_brand
ORDER BY average_price DESC;


-- Query 17: Retail platform pricing analysis

SELECT stores.store_name,
       COUNT(*) AS total_listings,
       ROUND(AVG(price_listings.price_usd), 2)
       AS average_price
FROM stores
INNER JOIN price_listings
ON stores.store_id = price_listings.store_id
GROUP BY stores.store_name
ORDER BY average_price DESC;


-- Query 18: RAM and price analysis

SELECT smartphones.ram,
       COUNT(*) AS total_listings,
       ROUND(AVG(price_listings.price_usd), 2)
       AS average_price
FROM smartphones
INNER JOIN price_listings
ON smartphones.phone_id = price_listings.phone_id
GROUP BY smartphones.ram
ORDER BY smartphones.ram;


-- Query 19: Storage and price analysis

SELECT smartphones.storage,
       COUNT(*) AS total_listings,
       ROUND(AVG(price_listings.price_usd), 2)
       AS average_price
FROM smartphones
INNER JOIN price_listings
ON smartphones.phone_id = price_listings.phone_id
GROUP BY smartphones.storage
ORDER BY smartphones.storage;


-- Query 20: Premium listings by brand

SELECT smartphones.phone_brand,
       COUNT(*) AS premium_listings
FROM smartphones
INNER JOIN price_listings
ON smartphones.phone_id = price_listings.phone_id
WHERE price_listings.price_usd > 500
GROUP BY smartphones.phone_brand
ORDER BY premium_listings DESC;
