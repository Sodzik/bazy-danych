--1--
SELECT * FROM actor WHERE first_name="Ed";

--2--
SELECT * FROM actor WHERE (first_name LIKE 'B%' OR first_name LIKE 'W%') AND last_name LIKE 'D%';

--3--
SELECT 
    UPPER(LEFT(title, 1)) AS litera,
    COUNT(*) AS ileFilmow
FROM film
GROUP BY UPPER(LEFT(title, 1))
ORDER BY litera;

--4--
SELECT s.first_name, s.last_name, a.address FROM staff AS s 
JOIN address AS a ON s.address_id = a.address_id WHERE first_name="Mike";

--5--
SELECT f.title FROM film AS f 
JOIN film_category AS fc ON f.film_id = fc.film_id 
JOIN category AS c ON fc.category_id = c.category_id;

--6--
SELECT 
    CONCAT(UPPER(LEFT(a.first_name, 1)), LOWER(SUBSTRING(a.first_name, 2))) AS imie,
    CONCAT(UPPER(LEFT(a.last_name, 1)), LOWER(SUBSTRING(a.last_name, 2))) AS nazwisko,
    COUNT(fa.film_id) AS liczba_filmow
FROM actor AS a
JOIN film_actor AS fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id
ORDER BY liczba_filmow DESC
LIMIT 1;

--7--
SELECT c.city, a.address 
FROM city AS c 
LEFT JOIN address AS a USING (city_id) ;

SELECT c.*, a.address_id 
FROM address AS a 
RIGHT JOIN city AS c USING (city_id) 
WHERE a.address IS NULL;

--8--
SELECT 
    co.country AS kraj, 
    COUNT(cu.customer_id) AS liczba_klientow
FROM customer AS cu
JOIN address AS a ON cu.address_id = a.address_id
JOIN city AS ci ON a.city_id = ci.city_id
JOIN country AS co ON ci.country_id = co.country_id
GROUP BY co.country_id, co.country
ORDER BY liczba_klientow DESC;

--9--
SELECT COUNT()