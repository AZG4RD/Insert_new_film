-- =============================================================
-- Task: Applying the INSERT Statement
-- Database: Pagila (PostgreSQL)
-- Favorite film: Interstellar (2014)
-- =============================================================


-- =============================================================
-- Step 1: Add favorite film to the "film" table
-- =============================================================

INSERT INTO film (
    title,
    description,
    release_year,
    language_id,
    rental_duration,
    rental_rate,
    length,
    replacement_cost,
    rating,
    last_update
)
VALUES (
    'Interstellar',
    'A team of explorers travel through a wormhole in space in an attempt to ensure humanitys survival.',
    2014,
    1,           -- English
    14,          -- rental_duration = 2 weeks as required
    4.99,        -- rental_rate = 4.99 as required
    169,
    24.99,
    'PG-13',
    NOW()
);


-- =============================================================
-- Step 2: Add actors to the "actor" table
-- (leading roles in Interstellar)
-- =============================================================

INSERT INTO actor (first_name, last_name, last_update)
VALUES
    ('Matthew',     'McConaughey',  NOW()),
    ('Anne',        'Hathaway',     NOW()),
    ('Jessica',     'Chastain',     NOW()),
    ('Michael',     'Caine',        NOW());


-- =============================================================
-- Step 3: Link actors to the film in "film_actor" table
-- =============================================================

INSERT INTO film_actor (actor_id, film_id, last_update)
SELECT a.actor_id, f.film_id, NOW()
FROM actor a
CROSS JOIN film f
WHERE a.last_name IN ('McConaughey', 'Hathaway', 'Chastain', 'Caine')
  AND f.title = 'Interstellar';


-- =============================================================
-- Step 4: Add film to store inventory
-- =============================================================

INSERT INTO inventory (film_id, store_id, last_update)
SELECT film_id, 1, NOW()
FROM film
WHERE title = 'Interstellar';


-- =============================================================
-- Verification queries
-- =============================================================

-- Check film was added
SELECT film_id, title, rental_rate, rental_duration, release_year
FROM film
WHERE title = 'Interstellar';

-- Check actors were added
SELECT a.actor_id, a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Interstellar';

-- Check inventory
SELECT i.inventory_id, f.title, i.store_id
FROM inventory i
JOIN film f ON i.film_id = f.film_id
WHERE f.title = 'Interstellar';
