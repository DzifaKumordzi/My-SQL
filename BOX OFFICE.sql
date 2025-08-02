-- create database --
CREATE DATABASE Box_Office;

-- create table --
CREATE TABLE movies (id INTEGER PRIMARY KEY, name TEXT, release_year INTEGER);

-- insert values --
INSERT INTO movies VALUES (1, "Avatar", 2009);
INSERT INTO movies VALUES (2, "Titanic", 1997);
INSERT INTO movies VALUES (3, "Star Wars: Episode IV - A New Hope", 1977);
INSERT INTO movies VALUES (4, "Shrek 2", 2004);
INSERT INTO movies VALUES (5, "The Lion King", 1994);
INSERT INTO movies VALUES (6, "Disney's Up", 2009); 
INSERT INTO movies VALUES (7, "Spiderman", 2008);
INSERT INTO movies VALUES (8, "Moana", 2024);
INSERT INTO movies VALUES (9, "Straw", 2025);
INSERT INTO movies VALUES (10, "Wildlife",2000);

-- select all movies ---
SELECT*
FROM movies;

-- where --
SELECT name, release_year
FROM movies
WHERE release_year> 2000;

-- order --
SELECT name, release_year
FROM movies
ORDER BY release_year;

SELECT name, release_year
FROM movies
ORDER BY release_year DESC;

-- limiting output --
SELECT name, release_year
FROM movies
ORDER BY release_year DESC
LIMIT 5;

-- aggregating --
SELECT COUNT(name) AS movie_count
FROM movies;