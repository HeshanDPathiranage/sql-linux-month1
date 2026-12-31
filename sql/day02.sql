-- Day 01 — PostgreSQL 18 Filtering Practice (dvdrental database)

-- 1. AND + OR (use parentheses because AND has higher precedence than OR)
SELECT title, rating, rental_rate
FROM film
WHERE (rating = 'PG' OR rating = 'PG-13')
  AND rental_rate <= 2.99;

-- 2. IN (cleaner alternative to multiple OR conditions)
SELECT title, rating
FROM film
WHERE rating IN ('G', 'PG', 'PG-13');

-- 3. BETWEEN (inclusive: includes both 5 and 15)
SELECT title, rating, replacement_cost
FROM film
WHERE rating = 'R'
  AND replacement_cost BETWEEN 5 AND 15;

-- 4. LIKE — prefix match (starts with 'P')
SELECT first_name, last_name
FROM customer
WHERE first_name LIKE 'P%';

-- 5. LIKE — case-sensitive substring search
SELECT title
FROM film
WHERE title LIKE '%Truman%';

-- 6. LOWER() + LIKE — portable case-insensitive search
SELECT title
FROM film
WHERE LOWER(title) LIKE '%truman%';

-- 7. ILIKE — PostgreSQL case-insensitive search
SELECT title
FROM film
WHERE title ILIKE '%truman%';

-- 8. IS NULL (missing return dates)
SELECT rental_id, rental_date, return_date
FROM rental
WHERE return_date IS NULL;

-- 9. IS NOT NULL (populated secondary addresses)
SELECT address_id, address, address2
FROM address
WHERE address2 IS NOT NULL;
