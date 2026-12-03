USE sakila;

-- Exercise 1
SELECT COUNT(*) AS number_of_copies
FROM inventory
WHERE film_id = (
    SELECT film_id
    FROM film
    WHERE title = 'HUNCHBACK IMPOSSIBLE'
);

-- Exercise 2
SELECT *
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
);

-- Exercise 3
SELECT *
FROM actor
WHERE actor_id IN (
    SELECT actor_id
    FROM film_actor
    WHERE film_id = (
        SELECT film_id
        FROM film
        WHERE title = 'ALONE TRIP'
    )
);

