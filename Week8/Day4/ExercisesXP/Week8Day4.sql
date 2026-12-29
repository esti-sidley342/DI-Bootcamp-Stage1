-- Exercise 1 - items and customers

-- Get all the items, ordered by price from lowest to highest
SELECT *              -- * means every column
FROM items            -- the table to get the data from
ORDER BY price ASC;   -- sort by price; ASC = ascending (lowest first)

-- Get the items that cost 80 or more, from most to least expensive
SELECT *              -- * means every column
FROM items            -- the table to get the data from
WHERE price >= 80     -- >= means 80 itself is included
ORDER BY price DESC;  -- sort by price; DESC = descending (highest first)

-- Get the first 3 customers in alphabetical order by first name
SELECT first_name, surname   -- list the columns by name to leave out the primary key
FROM customers                 -- the table to get the data from
ORDER BY first_name ASC        -- sort by first name; ASC = A to Z
LIMIT 3;                       -- return only the first 3 rows

-- Get only the customers' last names, in reverse alphabetical order
SELECT surname          -- only this column, nothing else
FROM customers            -- the table to get the data from
ORDER BY surname DESC;  -- sort by last name; DESC = Z to A

-- Exercise 2 - DVD rental database
-- Get every column for all the customers
SELECT *         -- * means every column
FROM customer;   -- the table to get the data from

-- Show each customer's first and last name together in one column
SELECT first_name || ' ' || last_name AS full_name   -- || joins text; ' ' adds a space; AS names the column
FROM customer;                                       -- the table to get the data from

-- Get each account creation date once
SELECT DISTINCT create_date   -- DISTINCT removes the duplicates
FROM customer;                -- the table to get the data from

-- Get all the customer details, sorted by first name from Z to A
SELECT *                    -- * means every column
FROM customer               -- the table to get the data from
ORDER BY first_name DESC;   -- sort by first name; DESC = descending (Z to A)

-- Get selected film details, from the cheapest to the most expensive rental
SELECT film_id, title, description, release_year, rental_rate   -- only the columns asked for
FROM film                                                       -- the table to get the data from
ORDER BY rental_rate ASC;                                       -- sort by rental rate; ASC = lowest first

-- Get the address and phone number for everyone in the Texas district
SELECT address, phone       -- only the columns asked for
FROM address                -- the table to get the data from
WHERE district = 'Texas';   -- keep only rows where the district is Texas

-- Get all the details for films 15 and 150
SELECT *                      -- * means every column
FROM film                     -- the table to get the data from
WHERE film_id IN (15, 150);   -- keep rows where the id is 15 or 150

-- Check whether Back to the Future is in the database
SELECT film_id, title, description, length, rental_rate   -- only the columns asked for
FROM film                                                 -- the table to get the data from
WHERE title ILIKE 'Back to the Future';                   -- ILIKE ignores upper and lower case

-- Get the films whose title starts with "Ba", as in Back to the Future
SELECT film_id, title, description, length, rental_rate   -- only the columns asked for
FROM film                                                 -- the table to get the data from
WHERE title ILIKE 'ba%';                                  -- starts with "ba"; % = anything after it

-- Get the 10 cheapest films to rent
SELECT film_id, title, rental_rate       -- the film and its price
FROM film                                -- the table to get the data from
ORDER BY rental_rate ASC, film_id ASC    -- cheapest first; film_id decides the order of ties
LIMIT 10;                                -- return only the first 10 rows

-- Get the next 10 cheapest films without using LIMIT
SELECT film_id, title, rental_rate       -- the film and its price
FROM film                                -- the table to get the data from
ORDER BY rental_rate ASC, film_id ASC    -- same order as before
OFFSET 10 ROWS                           -- skip the first 10 rows
FETCH NEXT 10 ROWS ONLY;                 -- then return the next 10


-- Get every payment along with the name of the customer who made it
SELECT c.first_name, c.last_name, p.amount, p.payment_date   -- c = customer columns, p = payment columns
FROM customer AS c                                           -- first table, nicknamed c
INNER JOIN payment AS p                                      -- second table, nicknamed p
    ON c.customer_id = p.customer_id                         -- match each payment to its customer
ORDER BY c.customer_id ASC, p.payment_date ASC;              -- by customer id from 1 up, then oldest payment first

-- Get the films that have no copies in the inventory
SELECT f.film_id, f.title         -- the film's id and title
FROM film AS f                    -- the table whose rows we keep in full
LEFT JOIN inventory AS i          -- add matching inventory rows, or NULL if there are none
    ON f.film_id = i.film_id      -- match each copy to its film
WHERE i.inventory_id IS NULL      -- keep only the films with no match
ORDER BY f.title;                 -- sort alphabetically by title

-- Get each city along with the country it's in
SELECT ci.city, co.country              -- the city name and its country name
FROM city AS ci                         -- first table, nicknamed ci
INNER JOIN country AS co                -- second table, nicknamed co
    ON ci.country_id = co.country_id    -- match each city to its country
ORDER BY co.country, ci.city;           -- sort by country, then by city within each country

-- Get every payment with its customer, ordered by the staff member who took it
SELECT c.customer_id, c.first_name, c.last_name,   -- the customer's details
       p.amount, p.payment_date,                   -- the payment's details
       p.staff_id                                  -- the seller, so you can see the grouping
FROM customer AS c                                 -- first table, nicknamed c
INNER JOIN payment AS p                            -- second table, nicknamed p
    ON c.customer_id = p.customer_id               -- match each payment to its customer
ORDER BY p.staff_id ASC;                           -- sort by staff member id: seller 1, then seller 2
