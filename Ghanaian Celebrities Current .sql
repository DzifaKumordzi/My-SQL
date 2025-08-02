CREATE TABLE persons (person_id INT PRIMARY KEY AUTO_INCREMENT,full_name VARCHAR(100) NOT NULL,birth_date DATE,gender ENUM('Male', 'Female') NOT NULL,location VARCHAR(100));
    
    INSERT INTO persons (full_name, birth_date, gender, location) VALUES
('Sarkodie', '1988-07-10', 'Male', 'Tema'),
('Jackie Appiah', '1983-12-05', 'Female', 'Accra'),
('Stonebwoy', '1988-03-05', 'Male', 'Ashaiman'),
('Efya Nokturnal', '1987-04-10', 'Female', 'Kumasi'),
('John Dumelo', '1984-02-03', 'Male','Ho'),
('King Promise', '1995-08-16', 'Male', 'Accra'),
('Majid Michel', '1980-09-22', 'Male', 'Accra'),
('Yvonne Nelson', '1985-11-12', 'Female', 'Accra'),
('Kwesi Arthur', '1994-12-18', 'Male', 'Tema'),
('Kidi', '1993-08-18', 'Male', 'Accra'),
('Shatta Wale', '1984-10-17', 'Male','Accra'),
('Samini', '1982-12-22', 'Male', 'Accra'),
('M.anifest', '1982-11-20', 'Male', 'Madina'),
('Nadia Buari', '1982-11-21', 'Female', 'Takoradi'),
('Medikal', '1993-04-04', 'Male', 'Accra'),
('Black Sherif', '2002-01-09', 'Male', 'Accra'),
('Wendy Shay', '1996-02-20', 'Female', 'Accra'),
('Joe Mettle', '1988-07-05', 'Male', 'Accra'),
('Kofi Kinaata', '1990-04-15', 'Male','Takoradi'),
('Strongman Burner', '1993-02-10', 'Male', 'Kumasi'),
('Kwaw Ansah', '1941-02-24', 'Male','Accra'),
('Adjetey Anang', '1973-07-11', 'Male','Accra'),
('Lydia Forson', '1984-10-24', 'Female','Accra'),
('Joselyn Dumas', '1980-08-31', 'Female','Accra'),
('Nana Ama McBrown', '1977-08-15', 'Female', 'Accra'),
('Efia Odo', '1990-03-20', 'Female','Accra'),
('Naa Ashorkor', '1988-05-24', 'Female','Accra'),
('Akrobeto (Akwasi Boadi)', '1962-09-12', 'Male','Accra'),
('Lil Win (Kwadwo Nkansah)', '1987-08-15', 'Male','Kumasi'),
('Vivian Jill Lawrence', '1983-09-11', 'Female','Accra');

CREATE TABLE profession (profession_id INT PRIMARY KEY AUTO_INCREMENT,person_id INT NOT NULL,profession_name VARCHAR(100),other_occupation VARCHAR(100),
start_year INT,FOREIGN KEY (person_id) REFERENCES persons(person_id));
    
INSERT INTO profession (person_id, profession_name, other_occupation, start_year) VALUES
(1, 'Musician', 'Rapper', 2005),                         
(2, 'Actress', 'Brand Ambassador', 2001),                
(3, 'Musician', 'Performer', 2009),                      
(4, 'Musician', 'Songwriter', 2008),                     
(5, 'Actor', 'Politician', 2005),                        
(6, 'Musician', 'Performer', 2016),                      
(7, 'Actor', 'Evangelist', 2000),                        
(8, 'Actress', 'Producer', 2000),                        
(9, 'Musician', 'Rapper', 2016),                         
(10, 'Musician', 'Performer', 2015),                    
(11, 'Musician', 'Rapper', 2004),                       
(12, 'Musician', 'Performer', 2004),                     
(13, 'Musician', 'Rapper', 2005),                        
(14, 'Actress', 'Philanthropist', 2005),                 
(15, 'Musician', 'Rapper', 2014),                        
(16, 'Musician', 'Performer', 2019),                     
(17, 'Musician', 'Midwife', 2018),                       
(18, 'Musician', 'Worship Leader', 2011),                
(19, 'Musician', 'Songwriter', 2012),                    
(20, 'Musician', 'Rapper', 2013),                        
(21, 'Film Director', 'Producer', 1970),                 
(22, 'Actor', 'Lecturer', 2000),                         
(23, 'Actress', 'Writer', 2005),                         
(24, 'Actress', 'TV Host', 2008),                        
(25, 'Actress', 'TV Presenter', 2001),                   
(26, 'Actress', 'Influencer', 2015),                     
(27, 'Actress', 'Broadcaster', 2007),                    
(28, 'Actor', 'TV Presenter', 1999),                     
(29, 'Actor', 'Musician', 2010),                         
(30, 'Actress', 'Producer', 2005);  

CREATE TABLE movies (movie_id INT PRIMARY KEY AUTO_INCREMENT,title VARCHAR(150) NOT NULL,release_year INT,
revenue DECIMAL(12, 2),movie_language VARCHAR(50),actor_id INT NOT NULL,FOREIGN KEY (actor_id) REFERENCES persons(person_id));
    
-- inserting values into table --
INSERT INTO movies (title, release_year, revenue, movie_language, actor_id) VALUES
('The Perfect Picture', 2009, 1560000, 'English', 1),
('4Play', 2010, 1300000, 'English', 2),
('Somewhere in Africa', 2011, 1950000, 'English', 3),
('Single and Married', 2012, 1690000, 'English', 4),
('Potato Potahto', 2017, 1430000, 'English', 5),
('A Sting in a Tale', 2009, 1170000, 'English', 6),
('Love or Something Like That', 2014, 1235000, 'English', 7),
('Sidechic Gang', 2018, 1105000, 'English', 8),
('Heels and Sneakers', 2016, 910000, 'English', 9),
('The Perfect Picture: 10 Years Later', 2019, 1625000, 'English', 10),
('Away Bus', 2019, 1040000, 'Twi', 11),
('Azonto Ghost', 2013, 975000, 'Twi', 12),
('Sekina', 2015, 780000, 'Twi', 13);


CREATE TABLE songs (song_id INT PRIMARY KEY AUTO_INCREMENT,title VARCHAR(150) NOT NULL,release_year INT,revenue DECIMAL(12, 2),
    language VARCHAR(50),singer_id INT NOT NULL,FOREIGN KEY (singer_id) REFERENCES persons(person_id));
    
INSERT INTO songs (title, release_year, revenue, language, singer_id) VALUES
('Pain Killer', 2021, 1335000, 'English & Twi', 1),
('Therapy', 2023, 15000000, 'English/Patois', 3),
('For You', 2019, 43500, 'English & Twi', 4),
('Terminator', 2023, 15000000, 'English & Twi', 6),
('Grind Day', 2017, 90000, 'English', 9),
('Touch It', 2017, 18000000, 'English', 10),
('My Level', 2018, 0, 'English/Patois', 11),
('Linda', 2004, 0, 'English', 12),
('God MC', 2016, 4650000, 'English', 13),
('Omo Ada', 2019, 0, 'English & Twi', 15),
('Kwaku the Traveller', 2022, 1500000, 'English & Twi', 16),
('Saturday Night', 2020, 0, 'English & Twi', 17),
('Bo Noo Ni', 2018, 0, 'English & Twi', 18),
('Susuka', 2019, 0, 'Fante', 19),
('Papa', 2019, 0, 'Twi & English', 20),
('Young Bull', 2021, 3450000, 'Twi', 20),
('Casanovy', 2022, 0, 'Twi', 29);


CREATE TABLE award (award_id INT PRIMARY KEY AUTO_INCREMENT,award_name VARCHAR(100),category VARCHAR(100),
    year_won INT,person_id INT NOT NULL,FOREIGN KEY (person_id) REFERENCES persons(person_id));


INSERT INTO award (award_name, category, year_won, person_id) VALUES
('BET Awards', 'Best International Act: Africa', 2012, 1),
('Africa Movie Academy Awards', 'Best Actress', 2010, 2),
('International Reggae and World Music Awards', 'Best African Dancehall Artist', 2020, 3),
('Ghana Music Awards', 'Best Female Vocal Performance', 2014, 4),
('Ghana Movie Awards', 'Best Actor in a Leading Role', 2013, 5),
('3Music Awards', 'Song of the Year', 2021, 6),
('Africa Movie Academy Awards', 'Best Actor in a Leading Role', 2012, 7),
('Africa Magic Viewers Choice Awards', 'Best Actress', 2015, 8),
('Vodafone Ghana Music Awards', 'Hip Hop Song of the Year', 2018, 9),
('Vodafone Ghana Music Awards', 'Artiste of the Year', 2019, 10),
('International Reggae and World Music Awards', 'Best African Dancehall Artist', 2014, 11),
('MOBO Awards', 'Best African Act', 2006, 12),
('Ghana Music Awards', 'Hip Hop Song of the Year', 2017, 13),
('Pan African Film Festival', 'Best Actress', 2014, 14),
('Vodafone Ghana Music Awards', 'Best Hiplife/HipHop Artiste', 2019, 15),
('BET Awards', 'Best International Flow', 2023, 16),
('Ghana Music Awards', 'New Artiste of the Year', 2019, 17),
('VGMA', 'Gospel Artiste of the Year', 2017, 18),
('Vodafone Ghana Music Awards', 'Songwriter of the Year', 2016, 19),
('Ghana Music Awards', 'Best Rapper', 2018, 20),
('Africa Movie Academy Awards', 'Lifetime Achievement', 2007, 21),
('Ghana Movie Awards', 'Best Actor', 2011, 22),
('Africa Movie Academy Awards', 'Best Actress in a Supporting Role', 2009, 23),
('Ghana Movie Awards', 'Best Actress in a Lead Role', 2011, 24),
('United Showbiz Awards', 'Favorite Female Celebrity', 2021, 25),
('Ghana Movie Awards', 'Best Supporting Actress', 2013, 26),
('Radio and Television Personality Awards', 'TV Entertainment Show Host', 2016, 27),
('Exclusive Men of the Year Awards', 'Legendary Award', 2020, 28),
('Kumawood Awards', 'Favorite Actor', 2015, 29),
('Kumawood Awards', 'Best Actress', 2017, 30);


-- 1. Total Revenue Generated by Each Profession--
SELECT profession_name,SUM(COALESCE(m.revenue, 0) + COALESCE(s.revenue, 0)) AS total_revenue
FROM profession pr
LEFT JOIN movies m ON pr.person_id = m.actor_id
LEFT JOIN songs s ON pr.person_id = s.singer_id
GROUP BY profession_name
ORDER BY total_revenue DESC;

-- 2. Total Awards per Song -- 
SELECT s.title,COUNT(a.award_id) AS total_awards
FROM songs s
JOIN award a ON s.song_id = a.song_id
GROUP BY s.song_id
ORDER BY total_awards DESC;

-- 3. Average Revenue per Movie by Genre --
SELECT genre,ROUND(AVG(revenue), 2) AS avg_revenue
FROM movies
GROUP BY genre
ORDER BY avg_revenue DESC;

-- 4. Celebrities Who Won Awards Before 2015 --
SELECT DISTINCT p.full_name,a.year
FROM persons p
JOIN award a ON p.person_id = a.person_id
WHERE a.year < 2015
ORDER BY a.year ASC;

-- 5. Songs with Revenue Above 1 Million --
SELECT title,revenue,genre,language
FROM songs
WHERE revenue > 1000000
ORDER BY revenue DESC;


-- 6. Movies and Songs in the Same Language --
SELECT s.title AS song_title,m.title AS movie_title,s.language
FROM songs s
JOIN movies m ON s.language = m.language
ORDER BY s.language;


-- 7. Most Popular Genres for Movies and Songs -- 
SELECT genre, COUNT(*) AS count, 'Movie' AS type FROM movies
GROUP BY genre
UNION ALL
SELECT genre, COUNT(*) AS count, 'Song' AS type FROM songs
GROUP BY genre
ORDER BY genre;


-- 8. Celebrities Born in Accra --
SELECT full_name, dob FROM persons
WHERE location = 'Accra';


-- 9. Highest Revenue Song Per Artist --
SELECT p.full_name,s.title,MAX(s.revenue) AS revenue
FROM persons p
JOIN songs s ON p.person_id = s.singer_id
GROUP BY p.person_id
ORDER BY revenue DESC;


-- 10. Most Awarded Song and Artist --
SELECT s.title,p.full_name,COUNT(a.award_id) AS award_count
FROM songs s
JOIN award a ON s.song_id = a.song_id
JOIN persons p ON s.singer_id = p.person_id
GROUP BY s.song_id
ORDER BY award_count DESC
LIMIT 1;


-- 11. Count of Celebrities per Gender -- 
SELECT gender, COUNT(*) AS total
FROM persons
GROUP BY gender;


-- 12. Celebrities Who Are Actors and Musicians --
SELECT p.full_name
FROM persons p
JOIN profession pr1 ON p.person_id = pr1.person_id AND pr1.profession_name = 'Actor'
JOIN profession pr2 ON p.person_id = pr2.person_id AND pr2.profession_name = 'Musician';


-- 13. Revenue from English Songs Only --
SELECT SUM(revenue) AS total_english_revenue
FROM songs
WHERE language = 'English';


-- 14. Average Start Year by Profession --
SELECT profession_name,ROUND(AVG(start_year), 0) AS avg_start_year
FROM profession
GROUP BY profession_name
ORDER BY avg_start_year;


-- 15. Celebrities With More Than 3 Awards --
SELECT p.full_name,COUNT(a.award_id) AS award_count
FROM persons p
JOIN award a ON p.person_id = a.person_id
GROUP BY p.person_id
HAVING COUNT(a.award_id) > 3
ORDER BY award_count DESC;


-- 16. Songs Released Before 2010 --
SELECT title, genre, revenue, language
FROM songs
WHERE year < 2010
ORDER BY year;


-- 17. Top 3 Revenue Generating Movies by Language --
SELECT language,title,revenue
FROM (SELECT *,RANK() OVER (PARTITION BY language ORDER BY revenue DESC) AS rnk FROM movies) ranked
WHERE rnk <= 3;


-- 18. Gender Breakdown of Award Winners --
SELECT p.gender,COUNT(a.award_id) AS total_awards
FROM persons p
JOIN award a ON p.person_id = a.person_id
GROUP BY p.gender;


-- 19. Side Jobs Held by Celebrities --
SELECT full_name,side_job
FROM persons p
JOIN profession pr ON p.person_id = pr.person_id
WHERE pr.side_job IS NOT NULL;


-- 20. Song Count per Language --
SELECT language,COUNT(*) AS total_songs
FROM songs
GROUP BY language
ORDER BY total_songs DESC;


