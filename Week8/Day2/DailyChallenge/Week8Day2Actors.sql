CREATE TABLE actors (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    number_of_oscars SMALLINT NOT NULL DEFAULT 0
);

INSERT INTO actors (first_name, last_name, date_of_birth, number_of_oscars)
VALUES
    ('Matt', 'Damon', '1970-10-08', 1),
    ('Keanu', 'Reeves', '1964-09-02', 0),
    ('Meryl', 'Streep', '1949-06-22', 3),
    ('Denzel', 'Washington', '1954-12-28', 2),
    ('Tom', 'Hanks', '1956-07-09', 2);

SELECT * FROM actors;

SELECT COUNT(*)
FROM actors;

INSERT INTO actors (first_name, last_name)
VALUES ('Michael J.', 'Fox');
