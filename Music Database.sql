 USE sakila;
 
 
 
 -- USER TABLE --
  CREATE TABLE users(
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(50) NOT NULL UNIQUE,
  date_of_birth DATE
  );
  DESCRIBE followers;
 
  
   -- ARTIST TABLE --
   CREATE TABLE artists(
   artist_id INT AUTO_INCREMENT PRIMARY KEY,
   Name VARCHAR(255) NOT NULL,
   genre VARCHAR(50)
   );
     
                -- ALBUM TABLE --
   CREATE TABLE albums(
   album_id INT AUTO_INCREMENT PRIMARY KEY,
   artist_id INT,
   name VARCHAR(50) NOT NULL,
   release_date DATE,
   FOREIGN KEY(artist_id) REFERENCES artists(artist_id)
   );
   
   
             -- TRACKS TABLE --
CREATE TABLE tracks(
track_id INT AUTO_INCREMENT PRIMARY KEY,
album_id INT,
Name VARCHAR(50) NOT NULL,
duration INT NOT NULL,
FOREIGN KEY (album_id) REFERENCES albums(album_id),
UNIQUE (album_id, name)
);

           -- PLAYLIST TABLE --
CREATE TABLE playlists(
playlist_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
name VARCHAR(50) NOT NULL,
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

DESCRIBE playlists;
   
                -- PLAYLIST_TRACK TABLE --
CREATE TABLE playlist_tracks(
playlist_id INT,
track_id INT,
PRIMARY KEY(playlist_id, track_id),
FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id),
FOREIGN KEY (track_id) REFERENCES tracks(track_id)
);

                       -- FOLLOWERS COUNT --
CREATE TABLE followers(
user_id INT,
artist_id INT,
PRIMARY KEY (user_id, artist_id),
FOREIGN KEY(user_id) REFERENCES users(user_id),
FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);



                                    -- LIKES TABLE --
CREATE TABLE likes(
user_id INT,
track_id INT,
like_date_time DATETIME ,
PRIMARY KEY (user_id, track_id),
FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (track_id) REFERENCES tracks(track_id)
);       -- 

DESCRIBE artists;


                -- USERS --
INSERT INTO Users (First_Name, Last_Name, Email, Date_of_Birth) VALUES
('Alice', 'Johnson', 'alice@email.com', '1990-03-15'),
('Bob', 'Smith', 'bob@email.com', '2001-09-22'),
('Charlie', 'Brown', 'charlie@email.com', '1993-07-08'),
('David', 'Taylor', 'david@email.com', '1988-11-30'),
('Emma', 'Davis', 'emma@email.com', '1995-05-10'),
('Frank', 'White', 'frank@email.com', '1983-04-17'),
('Grace', 'Miller', 'grace@email.com', '1992-01-25'),
('Henry', 'Johnson', 'henry@email.com', '2004-08-12'),
('Ivy', 'Lee', 'ivy@email.com', '1998-02-19'),
('Jack', 'Brown', 'jack@email.com', '1989-06-03'),
('Kate', 'Robinson', 'kate@email.com', '2005-09-14'),
('Leo', 'Davis', 'leo@email.com', '2000-12-27'),
('Mia', 'Clark', 'mia@email.com', '1997-03-08'),
('Noah', 'Smith', 'noah@email.com', '2003-07-20'),
('Olivia', 'Taylor', 'olivia@email.com', '1996-10-01'),
('Peter', 'Wilson', 'peter@email.com', '1982-05-06'),
('Quinn', 'Lee', 'quinn@email.com', '2001-08-29'),
('Ryan', 'Miller', 'ryan@email.com', '1994-11-11'),
('Sophia', 'Brown', 'sophia@email.com', '1980-02-14'),
('Tyler', 'Davis', 'tyler@email.com', '1999-04-23');




              -- ARTISTS --
INSERT INTO artists(artist_id, first_name, last_name, genre)
VALUES(1, 'Taylor', 'Swift', 'Pop and County');

INSERT INTO artists(first_name, last_name, genre)
VALUES('Bad', 'Bunny', 'Urban Music');

INSERT INTO artists(first_name, last_name, genre)
VALUES
('The', 'Weeknd', 'Pop, Culture'),
('Peso', 'Pluma', 'Regional Mexican'),
('Feid', '', 'Latin Urbano'),
('Travis', 'Scott', 'Traditional Hip Hop, lo-fi, ambient'),
('SZA', '', 'Alternative R&B, Indie, Hip Hop, Soul, chillwave'),
('KAROL', 'G', 'Latin Urbano'),
('Lana', 'Del Rey', 'Pop, Alternative, Indie, Rock, Soft Rock'),
('Chloe', '', 'R&B, Pop'),
('Nicki', 'Minaj', 'Hip Hop, Rap, Folkpop'),
('Doja', 'Cat', 'Hip Hop, Rap'),
('Beyonce', '', 'R&B, Soul, Hip Hop'),
('Rihana', '', 'Reggae, Pop, R&B'),
('Chris', 'Brown', 'R&B, Pop, Soul'),
('Benny', 'Blanco', 'Hip Hop, Rap'),
('Selena', 'Gomez', 'Pop, Electropop'),
('Billie', 'Eilish', 'Pop, Alternative, Electropop'),
('Ariana', 'Grande', 'Pop, J-pop, Dance/Electronic'),
('Miley', 'Cyrus', 'Peppy Pop Rock, R&B, Folkpop'),
('Nathaniel', 'Bassey', 'Afro, Gospel'),
('Maverick', 'City', 'Gospel'),
('Hillsong', '', 'Worship, Gospel'), 
('Dunsin', 'Oyekan', 'Afro, Gospel'),
('Burna Boy', '', 'Afrofusion, Afrobeats'), 
('WizKid', '', 'Afrobeats'),
('Davido', '', 'Afrobeats'),
('Tiwa Savage', '', 'Afrobeats'), 
('Mr Eazi', '', 'Afrobeats'), 
('Yemi Alade', '', 'Afropop, Afrobeats'), 
('Olamide', '', 'Hip hop, Afrobeats'),
('Phyno', '', 'Rap, Afrobeats'),
('Falz', '', 'Afrobeats, Hip Hop'),
('Simi', '', 'Afro Soul, Afrobeats'),
('Rema', '', 'Afrobeats, Trap'),
('Tekno', '', 'Afrobeats'),
('Naira Marley', '', 'Afrobeats'), 
('Runtown', '', 'Afrobeats'),
('Timaya', '', 'Dancehall, Afro Soca, Afrobeats'),
('Zlatan', '', 'Zanku, Afrobeats'),
('Kizz Daniel', '', 'Afropop'), 
('Tems', '', 'Alternative R&B, Neo Soul, Afrobeats'),
('Reekado Banks', '', 'Afrobeats, Afropop'), 
('Ayra Starr', '', 'R&B, Afropop, Afrobeats'), 
('Fireboy DML', '', 'Afro Life, Afrobeats, Afropop'),
('Blackpink', '', 'Kpop'),
('BTS', '', 'Kpop'),
('Exo', '', 'Kpop, Mandopop'),
('Twice', '', 'Kpop'),
('Got7', '', 'Kpop'),
('Red Velvet', '', 'Kpop'),
('NCT', '', 'Kpop'),
('Seventeen', '', 'Kpop'),
('IU', '', 'Kpop, R&B'),
('Monsta X', '', 'Kpop'),
('Jackson Wang', '', 'Kpop, K-rap'),
('Stray Kids', '', 'Kpop'),
('Jungkook', '', 'Kpop'),
('Jay Park', '', 'Kpop, K-rap'),
('Tyla', '', 'Afrobeats, Amapiano, R&B');
          
          
          

             -- ALBUMS --
INSERT INTO albums (artist_id, name, release_date)
VALUES
(1, 'Fearless', '2008-11-11'),
(1, '1989', '2014-10-27'),
(1, 'Red', '2012-10-22'),
-- Bad Bunny
(2, 'YHLQMDLG', '2020-02-29'),
(2, 'El Último Tour Del Mundo', '2020-11-27'),
(2, 'X 100PRE', '2018-12-24'),
-- The Weeknd
(3, 'After Hours', '2020-03-20'),
(3, 'Starboy', '2016-11-25'),
(3, 'Beauty Behind the Madness', '2015-08-28'),
-- Peso Pluma (Artist ID: 4)
(4, 'Mexican Soul', '2022-04-15'),
(4, 'Desert Rose', '2019-08-27'),
(4, 'Regional Vibes', '2016-12-10'),
-- Feid (Artist ID: 5)
(5, 'Ferxxo X', '2022-11-05'),
(5, 'Ferxxo XX', '2021-02-26'),
(5, 'Ferxxo', '2018-03-16'),
-- Travis Scott (Artist ID: 6)
(6, 'Utopia', '2023-05-12'), -- Hypothetical future release
(6, 'Astroworld', '2018-08-03'),
(6, 'Birds in the Trap Sing McKnight', '2016-09-02'),
-- SZA (Artist ID: 7)
(7, 'Ctrl', '2017-06-09'),
(7, 'Z', '2014-04-08'),
(7, 'See.SZA.Run', '2013-10-29'),
-- KAROL G (Artist ID: 8)
(8, 'KG0516', '2021-03-25'),
(8, 'Ocean', '2019-05-03'),
(8, 'Unstoppable', '2017-10-27'),
-- Lana Del Rey (Artist ID: 9)
(9, 'Chemtrails over the Country Club', '2021-03-19'),
(9, 'Norman Fucking Rockwell!', '2019-08-30'),
(9, 'Lust for Life', '2017-07-21'),
(9, 'Born to Die', '2012-01-27'),
-- Chloe x Halle
(10, 'Ungodly Hour', '2020-06-12'),
(10, 'The Kids Are Alright', '2018-03-23'),
(10, 'Sugar Symphony EP', '2016-04-29'),
-- Nicki Minaj
(11, 'Pink Friday', '2010-11-22'),
(11, 'The Pinkprint', '2014-12-15'),
(11, 'Queen', '2018-08-10'),
-- Doja Cat
(12, 'Hot Pink', '2019-11-07'),
(12, 'Amala', '2018-03-30'),
(12, 'Purrr!', '2014-08-05'),
-- Beyoncé
(13, 'Lemonade', '2016-04-23'),
(13, 'Beyoncé', '2013-12-13'),
(13, '4', '2011-06-24'),
-- Rihanna
(14, 'Anti', '2016-01-28'),
(14, 'Unapologetic', '2012-11-19'),
(14, 'Good Girl Gone Bad', '2007-06-05'),
-- Chris Brown
(15, 'F.A.M.E.', '2011-03-18'),
(15, 'Indigo', '2019-06-28'),
(15, 'X', '2014-09-12'),
-- Benny Blanco
(16, 'Friends Keep Secrets', '2018-12-07'),
(16, 'Latinos Unidos EP', '2020-12-04'),
(16, 'Eastside (with Halsey & Khalid)', '2018-07-12'),
-- Selena Gomez
(17, 'Rare', '2020-01-10'),
(17, 'Revival', '2015-10-09'),
(17, 'Stars Dance', '2013-07-19'),
-- Billie Eilish
(18, 'When We All Fall Asleep, Where Do We Go?', '2019-03-29'),
(18, 'Dont Smile at Me', '2017-08-11'),
(18, 'Happier Than Ever', '2021-07-30'),
-- Ariana Grande
(19, 'Thank U, Next', '2019-02-08'),
(19, 'Sweetener', '2018-08-17'),
(19, 'Dangerous Woman', '2016-05-20'),
-- Miley Cyrus
(20, 'Plastic Hearts', '2020-11-27'),
(20, 'Bangerz', '2013-10-04'),
(20, 'Cant Be Tamed', '2010-06-18'),
-- Nathaniel Bassey
(21, 'Hallelujah Again', '2021-04-02'),
(21, 'Jesus: The Resurrection & the Life', '2018-12-02'),
(21, 'This God Is Too Good', '2016-10-30'),
-- Maverick City
(22, 'Maverick City Vol. 3, Pt. 1', '2021-01-29'),
(22, 'Maverick City, Vol. 2', '2019-04-19'),
(22, 'Maverick City, Vol. 1', '2019-02-01'),
-- Hillsong Worship
(23, 'There Is More', '2018-04-06'),
(23, 'Let There Be Light', '2016-10-14'),
(23, 'Open Heaven / River Wild', '2015-10-16'),
-- Dunsin Oyekan
(24, 'The Gospel of the Kingdom', '2021-01-16'),
(24, 'Code Red', '2019-11-10'),
(24, 'Kingdom Now', '2019-02-03'),
-- Burna Boy
(25, 'Twice as Tall', '2020-08-14'),
(25, 'African Giant', '2019-07-26'),
(25, 'Outside', '2018-01-26'),
-- WizKid
(26, 'Made in Lagos', '2020-10-30'),
(26, 'Sounds from the Other Side', '2017-07-14'),
(26, 'Ayo', '2014-09-17'),
-- Davido,
(27, 'A Better Time', '2020-11-13'),
(27, 'A Good Time', '2019-11-22'),
(27, 'Omo Baba Olowo', '2012-07-17'),
-- Tiwa Savage
(28, 'Celia', '2020-08-27'),
(28, 'Once Upon a Time', '2013-07-03'),
(28, 'R.E.D', '2015-12-19'),
-- Mr Eazi
(29, 'Life Is Eazi, Vol. 2 - Lagos to London', '2018-11-09'),
(29, 'Life Is Eazi, Vol. 1 - Accra to Lagos', '2017-02-10'),
(29, 'Banku Music', '2013-12-10'),
-- Yemi Alade
(30, 'Empress', '2020-11-20'),
(30, 'Woman of Steel', '2019-08-30'),
(30, 'Black Magic', '2017-12-15'),
-- Olamide
(31, 'UY Scuti', '2021-06-18'),
(31, 'Carpe Diem', '2020-10-08'),
(31, '999', '2020-02-10'),
-- Phyno
(32, 'Deal with It', '2019-09-04'),
(32, 'The Playmaker', '2016-10-25'),
(32, 'No Guts No Glory', '2014-03-20'),
-- Falz
(33, 'Moral Instruction', '2019-01-15'),
(33, '27', '2017-10-27'),
(33, 'Stories That Touch', '2015-11-16'),
-- Simi
(34, 'Restless II', '2020-10-02'),
(34, 'Omo Charlie Champagne Vol. 1', '2019-04-19'),
(34, 'Simisola', '2017-09-08'),
-- Rema
(35, 'Rave & Roses', '2023-02-10'),
(35, 'RAA', '2022-07-22'),
(35, 'Rema', '2021-03-26'),
-- Tekno
(36, 'Old Romance', '2020-12-10'),
(36, 'Afrobeat', '2020-07-10'),
(36, 'Afropop Vol. 1', '2020-05-22'),
-- Naira Marley
(37, 'Coming', '2023-01-27'),
(37, 'Koleyewon', '2020-12-11'),
(37, 'Gotta Dance', '2015-02-21'),
-- Runtown
(38, 'Propaganda', '2022-09-30'),
(38, 'Tradition', '2019-05-31'),
(38, 'Ghetto University', '2015-11-23'),
-- Timaya
(39, 'Gratitude', '2020-11-18'),
(39, 'Chulo Vibes', '2019-02-08'),
(39, 'Epiphany', '2014-09-25'),
-- Zlatan
(40, 'Zanku', '2019-11-01'),
(40, 'Zlatan', '2019-11-01'), 
(40, 'Joy & Comfort', '2014-11-01'),
-- Kizz Daniel
(41, 'King of Love', '2020-06-25'),
(41, 'No Bad Songz', '2018-11-30'),
(41, 'New Era', '2016-05-14'),
-- Tems
(42, 'If Orange Was a Place', '2021-09-15'),
(42, 'For Broken Ears', '2020-09-25'),
(42, 'These Days', '2020-05-20'),
-- Reekado Banks
(43, 'Off the Record', '2020-11-27'),
(43, 'Spotlight', '2016-09-01'),
(43, 'Oluwa Ni', '2015-12-15'),
-- Ayra Starr
(44, '19 & Dangerous', '2023-03-03'),
(44, '19 & Dangerous (Deluxe)', '2023-03-10'),
(44, 'Ayra Starr', '2021-01-22'),
-- Fireboy DML
(45, 'Apollo', '2020-08-20'),
(45, 'Laughter, Tears & Goosebumps', '2019-11-29'),
(45, 'Jealous (EP)', '2018-12-03'),
-- Blackpink (Artist ID: 45)
(46, 'The Album', '2020-10-02'),
(46, 'Kill This Love', '2019-04-05'),
(46, 'Square Up', '2018-06-15'),
-- BTS (Artist ID: 46)
(47, 'BE', '2020-11-20'),
(47, 'Map of the Soul: 7', '2020-02-21'),
(47, 'Love Yourself: Answer', '2018-08-24'),
-- Exo (Artist ID: 47)
(48, 'Dont Fight The Feeling', '2021-06-07'),
(48, 'Obsession', '2019-11-27'),
(48, 'The War', '2017-07-18'),
-- Twice (Artist ID: 48)
(49, 'Formula of Love: O+T=<3', '2021-11-12'),
(49, 'Eyes Wide Open', '2020-10-26'),
(49, 'More & More', '2020-06-01'),
-- Got7 (Artist ID: 49)
(50, 'Breath of Love: Last Piece', '2020-11-30'),
(50, 'Dye', '2020-04-20'),
(50, 'Call My Name', '2019-11-04'),
-- Red Velvet (Artist ID: 50)
(51, 'Queendom', '2021-08-16'),
(51, 'The ReVe Festival: Finale', '2019-12-23'),
(51, 'The Perfect Red Velvet', '2018-01-29'),
-- NCT (Artist ID: 51)
(52, 'Resonance Pt. 1', '2020-10-12'),
(52, 'NCT 2020: Resonance Pt. 2', '2020-11-23'),
(52, 'NCT 127 Neo Zone', '2020-03-06'),
-- Seventeen (Artist ID: 52)
(53, 'Your Choice', '2021-06-18'),
(53, 'Semicolon', '2020-10-19'),
(53, 'Heng:garae', '2020-06-22'),
-- IU (Artist ID: 53)
(54, 'LILAC', '2021-03-25'),
(54, 'Love Poem', '2019-11-18'),
(54, 'Palette', '2017-04-21'),
-- Monsta X (Artist ID: 54)
(55, 'One of a Kind', '2021-06-01'),
(55, 'Fatal Love', '2020-11-02'),
(55, 'All About Luv', '2020-02-14'),
-- Jackson Wang (Artist ID: 55)
(56, 'Mirrors', '2019-10-25'),
(56, 'Bullet to the Heart', '2019-09-24'),
(56, 'Different Game', '2018-11-06'),
-- Stray Kids (Artist ID: 56)
(57, 'NOEASY', '2021-08-23'),
(57, 'IN生 (In Life)', '2020-09-14'),
(57, 'GO生 (Go Live)', '2020-06-17'),
-- IU (Artist ID: 57) -- Corrected entry, removed extra value
(58, 'LILAC', '2021-03-25'),
(58, 'Love Poem', '2019-11-18'),
(58, 'Palette', '2017-04-21'),
-- Jay Park (Artist ID: 58)
(59, 'The Road Less Traveled', '2019-11-11'),
(59, 'Ask Bout Me', '2018-07-20'),
(59, 'Everything You Wanted', '2016-10-20'),
-- Tyla (Artist ID: 59)
(60, 'Gettin'' Late', '2021-06-18'),
(60, 'Naked', '2019-05-17'),
(60, 'Deeper', '2018-03-02');


  
              -- TRACKS --
  
  
-- Taylor Swift - Fearless
INSERT INTO tracks (album_id, Name, duration)
VALUES
(1, 'Love Story', 235),
(1, 'You Belong with Me', 210);

-- Taylor Swift - 1989
INSERT INTO tracks (album_id, Name, duration)
VALUES
(2, 'Shake It Off', 220),
(2, 'Blank Space', 235);

-- Taylor Swift - Red
INSERT INTO tracks (album_id, Name, duration)
VALUES
(3, 'I Knew You Were Trouble', 230),
(3, '22', 225);

-- Bad Bunny - YHLQMDLG
INSERT INTO tracks (album_id, Name, duration)
VALUES
(4, 'Vete', 210),
(4, 'Safaera', 300);

-- Bad Bunny - El Último Tour Del Mundo
INSERT INTO tracks (album_id, Name, duration)
VALUES
(5, 'Dákiti', 200),
(5, 'Yo Visto Así', 215);

-- Bad Bunny - X 100PRE
INSERT INTO tracks (album_id, Name, duration)
VALUES
(6, 'MIA', 210),
(6, 'Caro', 220);

-- After Hours Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(7, 'Blinding Lights', 200),
(7, 'Save Your Tears', 220),
-- Starboy Album
(8, 'Starboy', 240),
(8, 'I Feel It Coming', 210),
-- Beauty Behind the Madness Album
(9, 'Cant Feel My Face', 230),
(9, 'The Hills', 200);

-- Mexican Soul Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(10, 'Tequila Nights', 220),
(10, 'Desert Rose', 240),
-- Desert Rose Album
(11, 'Desert Rose', 200),
(11, 'Cactus Dreams', 230),
-- Regional Vibes Album
(12, 'Fiesta Mexicana', 210),
(12, 'Mariachi Madness', 240);

-- Ferxxo X Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(13, 'Hoy', 200),
(13, 'Signal', 220),
-- Ferxxo XX Album
(14, 'La Modelo', 240),
(14, 'Soy Peor', 210),
-- Ferxxo Album
(15, 'Pa’ Morir Se Nace', 220),
(15, 'Soy Peor', 200);

-- Utopia Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(16, 'Highest in the Room', 230),
(16, 'SICKO MODE', 240),
-- Astroworld Album
(17, 'SICKO MODE', 210),
(17, 'STARGAZING', 200),
-- Birds in the Trap Sing McKnight Album
(18, 'Goosebumps', 220),
(18, 'Pick Up the Phone', 230);

-- Ctrl Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(19, 'Love Galore', 240),
(19, 'The Weekend', 210),
-- Z Album
(20, 'Julia', 200),
(20, 'Teenage Fever', 220),
-- See.SZA.Run Album
(21, 'Ice Moon', 230),
(21, 'Time Travel Undone', 240);

-- KG0516 Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(22, 'Tusa', 210),
(22, 'Bichota', 200),
-- Ocean Album
(23, 'Billionaire', 220),
(23, 'Ocean', 240),
-- Unstoppable Album
(24, 'Ahora Me Llama', 200),
(24, 'Tusa', 210);

-- Chemtrails over the Country Club Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(25, 'White Dress', 220),
(25, 'Chemtrails over the Country Club', 230),
-- Norman Fucking Rockwell! Album
(26, 'Venice Bitch', 240),
(26, 'Mariners Apartment Complex', 200),
-- Lust for Life Album
(27, 'Love', 210),
(27, 'Lust for Life', 220),
-- Born to Die Album
(28, 'Video Games', 230),
(28, 'Summertime Sadness', 240);

-- Ungodly Hour Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(29, 'Forgive Me', 200),
(29, 'Do It', 210),
-- The Kids Are Alright Album
(30, 'Happy Without Me', 220),
(30, 'Baby Girl', 230),
-- Sugar Symphony EP Album
(31, 'Drop', 240),
(31, 'Fall', 210);

-- Pink Friday Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(32, 'Super Bass', 200),
(32, 'Moment 4 Life', 220),
-- The Pinkprint Album
(33, 'Anaconda', 230),
(33, 'Feeling Myself', 240),
-- Queen Album
(34, 'Chun-Li', 210),
(34, 'Barbie Dreams', 200);

-- Hot Pink Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(35, 'Say So', 220),
(35, 'Like That', 230),
-- Amala Album
(36, 'Juicy', 240),
(36, 'Go to Town', 210),
-- Purrr! Album
(37, 'Mooo!', 200),
(37, 'Cookie Jar', 220);

-- Lemonade Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(38, 'Formation', 230),
(38, 'Sorry', 240),
-- Beyoncé Album
(39, 'Halo', 210),
(39, 'Single Ladies (Put a Ring on It)', 200),
-- 4 Album
(40, 'Run the World (Girls)', 220),
(40, 'Countdown', 230);

-- Anti Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(41, 'Work', 240),
(41, 'Needed Me', 210),
-- Unapologetic Album
(42, 'Diamonds', 200),
(42, 'Stay', 220),
-- Good Girl Gone Bad Album
(43, 'Umbrella', 230),
(43, 'Dont Stop the Music', 240);

-- F.A.M.E. Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(44, 'Yeah 3x', 210),
(44, 'Beautiful People', 200),
-- Indigo Album
(45, 'No Guidance', 220),
(45, 'Heat', 230),
-- X Album
(46, 'Dont Wake Me Up', 240),
(46, 'Turn Up the Music', 210);

-- Friends Keep Secrets Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(47, 'Eastside', 220),
(47, 'I Found You', 230),
-- Latinos Unidos EP Album
(48, 'Roses', 240),
(48, 'Care', 210),
-- Eastside (with Halsey & Khalid) Album
(49, 'Eastside', 200),
(49, 'Roses', 220);

-- Rare Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(50, 'Lose You to Love Me', 230),
(50, 'Rare', 240),
-- Revival Album
(51, 'Good for You', 210),
(51, 'Same Old Love', 200),
-- Stars Dance Album
(52, 'Come & Get It', 220),
(52, 'Slow Down', 230);

-- When We All Fall Asleep, Where Do We Go? Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(53, 'Bad Guy', 240),
(53, 'Bury a Friend', 210),
-- Dont Smile at Me Album
(54, 'Ocean Eyes', 200),
(54, 'Bellyache', 220),
-- Happier Than Ever Album
(55, 'NDA', 230),
(55, 'Happier Than Ever', 240);

-- Thank U, Next Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(56, 'Thank U, Next', 210),
(56, '7 Rings', 200),
-- Sweetener Album
(57, 'No Tears Left to Cry', 220),
(57, 'God Is a Woman', 230),
-- Dangerous Woman Album
(58, 'Into You', 240),
(58, 'Side to Side', 210);

-- Plastic Hearts Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(59, 'Midnight Sky', 200),
(59, 'Plastic Hearts', 220),
-- Bangerz Album
(60, 'Wrecking Ball', 230),
(60, 'We Cant Stop', 240),
-- Cant Be Tamed Album
(61, 'Cant Be Tamed', 210),
(61, 'Who Owns My Heart', 200);

-- Hallelujah Again Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(62, 'Hallelujah Challenge Praise Medley', 220),
(62, 'So Good', 230),
-- Jesus: The Resurrection & the Life Album
(63, 'Alagbada Ina', 240),
(63, 'Awamaridi', 210),
-- This God Is Too Good Album
(64, 'Imela', 200),
(64, 'No One Knows', 220);

-- Maverick City Vol. 3, Pt. 1 Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(65, 'Such an Awesome God', 230),
(65, 'Yahweh', 240),
-- Maverick City, Vol. 2 Album
(66, 'Promises', 210),
(66, 'Authority', 200),
-- Maverick City, Vol. 1 Album
(67, 'Refiner', 220),
(67, 'Holy Ghost', 230);

-- There Is More Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(68, 'Who You Say I Am', 240),
(68, 'So Will I (100 Billion X)', 210),
-- Let There Be Light Album
(69, 'Behold (Then Sings My Soul)', 200),
(69, 'What a Beautiful Name', 220),
-- Open Heaven / River Wild Album
(70, 'Transfiguration', 230),
(70, 'One Thing', 240);

-- The Gospel of the Kingdom Album
INSERT INTO tracks (album_id, Name, duration)
VALUES
(71, 'Yahweh', 210),
(71, 'Your Goodness', 200),
-- Code Red Album
(72, 'Imole De', 220),
(72, 'Most High', 230),
-- Kingdom Now Album
(73, 'You Are Good', 240),
(73, 'Song of Angels Ndi', 250);

-- Burna Boy - Album IDs 74-76
INSERT INTO tracks (album_id, Name, duration) VALUES
(74, 'Level Up', 240),
(74, 'African Vibration', 210),
(75, 'Odogwu', 192),
(75, 'Anybody', 212),
(76, 'Holy Ground (feat. Nicki Minaj)', 254),
(76, 'The Best (feat. Mayorkun)', 191);

-- WizKid - Album IDs 77-79
INSERT INTO tracks (album_id, Name, duration) VALUES
(77, 'Koroba', 202),
(77, 'Dangerous Love', 234),
(78, 'Doyin (feat. Simi)', 213),
(78, 'Kpalanga', 189),
(79, 'Shekere (feat. Angelique Kidjo)', 240),
(79, 'True Love', 205);

-- Davido - Album IDs 80-82
INSERT INTO tracks (album_id, Name, duration) VALUES
(80, 'Rock', 184),
(80, 'Julie', 212),
(81, 'Bia', 215),
(81, 'E Sure For Me', 202),
(82, 'Johnny', 206),
(82, 'Moral Instruction', 246);

-- Tiwa Savage - Album IDs 83-85
INSERT INTO tracks (album_id, Name, duration) VALUES
(83, 'Duduke', 172),
(83, 'Joromi', 246),
(84, 'Soundgasm', 197),
(84, 'Dumebi', 159),
(85, 'Enjoy', 171),
(85, 'Pana', 243);

-- Mr Eazi - Album IDs 86-88
INSERT INTO tracks (album_id, Name, duration) VALUES
(86, 'Koleyewon', 174),
(86, 'Coming', 228),
(87, 'Mad Over You', 215),
(87, 'Energy', 223),
(88, 'Balance', 209),
(88, 'I Cant Kill Myself', 193);

-- Yemi Alade - Album IDs 89-91
INSERT INTO tracks (album_id, Name, duration) VALUES
(89, 'Lagos Anthem', 177),
(89, 'Zanku', 193),
(90, 'Flex', 171),
(90, 'Jaho', 221),
(91, 'Damages', 184),
(91, 'Mr Rebel', 216);

-- Olamide - Album IDs 92-94
INSERT INTO tracks (album_id, Name, duration) VALUES
(92, 'Like', 238),
(92, 'Easy Jeje', 221),
(93, 'Bloody Samaritan', 196),
(93, 'Fashion Killer', 180),
(94, 'Peru', 179),
(94, 'Vibration', 174);


-- Phyno - Album IDs 95-97
INSERT INTO tracks (album_id, Name, duration) VALUES
(95, 'Bia', 214),
(95, 'Obiagu', 229),
(96, 'High Way (feat. DJ Kaywise)', 228),
(96, 'Yawa', 212),
(97, 'Chibuzo (feat. Flavour)', 196),
(97, 'Vibe (feat. Flavour)', 183);

-- Falz - Album IDs 98-100
INSERT INTO tracks (album_id, Name, duration) VALUES
(98, 'Squander (Remix)', 211),
(98, 'Child of the World', 225),
(99, 'Experience (feat. Niniola)', 234),
(99, 'Talk', 188),
(100, 'Girls (feat. Patoranking)', 206),
(100, 'Sweet Boy', 172);

-- Simi - Album IDs 101-103
INSERT INTO tracks (album_id, Name, duration) VALUES
(101, 'Woman', 199),
(101, 'Duduke', 214),
(102, 'Cinderella', 228),
(102, 'Lovin', 192),
(103, 'Selense', 207),
(103, 'Gone for Good', 219);

-- Rema - Album IDs 104-106
INSERT INTO tracks (album_id, Name, duration) VALUES
(104, 'Soundgasm', 193),
(104, 'Dumebi', 211),
(105, 'Spotlight', 202),
(105, 'Ravers Tune (feat. Young Jonn & Bluenax)', 176),
(106, 'FYN', 221),
(106, 'Trap Out The Submarine', 184);

-- Tekno - Album IDs 107-109
INSERT INTO tracks (album_id, Name, duration) VALUES
(107, 'Waka Waka', 196),
(107, 'Designer', 204),
(108, 'Skeleton', 210),
(108, 'Yur Luv', 189),
(109, 'Sudden', 207),
(109, 'Show Me Your Back', 222);

-- Naira Marley - Album IDs 110-112
INSERT INTO tracks (album_id, Name, duration) VALUES
(110, 'Koleyewon', 214),
(110, 'As E Dey Go', 183),
(111, 'Coming', 228),
(111, 'Aye', 210),
(112, 'Idi Oremi (Opotoyi, Pt. 2)', 196),
(112, 'Chi Chi', 212);

-- Runtown - Album IDs 113-115
INSERT INTO tracks (album_id, Name, duration) VALUES
(113, 'Emotions', 203),
(113, 'Tradition', 189),
(114, 'Propaganda', 216),
(114, 'Body Riddim (feat. Darkovibes & Bella Shmurda)', 182),
(115, 'Lagos Confidential', 207),
(115, 'Ghetto University', 195);

-- Timaya - Album IDs 116-118
INSERT INTO tracks (album_id, Name, duration) VALUES
(116, 'Balance', 208),
(116, 'The Mood', 194),
(117, 'Born to Win', 212),
(117, 'Something Must to Kill a Man', 183),
(118, 'Don Dada', 218),
(118, 'Pity 4 Us', 229);

-- Zlatan - Album IDs 119-121
INSERT INTO tracks (album_id, Name, duration) VALUES
(119, 'Cho Cho (feat. Davido & Mayorkun)', 194),
(119, 'Lagos Anthem', 208),
(120, 'Unripe Pawpaw (feat. Papisnoop, Oberz & Jamopyper)', 215),
(120, 'Yeye Boyfriend', 192),
(121, 'My Life', 221),
(121, 'Zlatan', 204);

-- Kizz Daniel - Album IDs 122-124
INSERT INTO tracks (album_id, Name, duration) VALUES
(122, 'Lie', 191),
(122, 'Chek', 213),
(123, 'Boys Are Bad', 206),
(123, 'Pak n Go', 196),
(124, 'Flex', 192),
(124, 'No Do', 199);

-- Tems - Album IDs 125-127
INSERT INTO tracks (album_id, Name, duration) VALUES
(125, 'Damages', 198),
(125, 'These Days', 215),
(126, 'Higher', 204),
(126, 'Mr Rebel', 190),
(127, 'Crazy Tings', 214),
(127, 'Replay', 202);

-- Reekado Banks - Album IDs 128-130
INSERT INTO tracks (album_id, Name, duration) VALUES
(128, 'Options (feat. Parker Ighile)', 186),
(128, 'Rora', 221),
(129, 'Katapot', 197),
(129, 'Easy Jeje', 212),
(130, 'Oluwa Ni', 203),
(130, 'Spotlight', 219);

-- Ayra Starr - Album IDs 131-133
INSERT INTO tracks (album_id, Name, duration) VALUES
(131, 'Bloody Samaritan', 205),
(131, 'Fashion Killer', 199),
(132, 'Away', 222),
(132, 'DITR', 194),
(133, 'Cast', 211),
(133, 'Snitch (feat. Fousheé)', 188);

-- Fireboy DML - Album IDs 134-136
INSERT INTO tracks (album_id, Name, duration) VALUES
(134, 'Airplane Mode', 208),
(134, 'Go Away', 191),
(135, 'Vibration', 214),
(135, 'Scatter', 203),
(136, 'Jealous', 196),
(136, 'What If I Say', 220);

-- Blackpink (Artist ID: 45) - Album IDs 137-139
INSERT INTO tracks (album_id, Name, duration) VALUES
(137, 'How You Like That', 208),
(137, 'Lovesick Girls', 221),
(138, 'Kill This Love', 189),
(138, 'DDU-DU DDU-DU', 209),
(139, 'DDU-DU DDU-DU', 209),
(139, 'As If Its Your Last', 194);

-- BTS (Artist ID: 46) - Album IDs 140-142
INSERT INTO tracks (album_id, Name, duration) VALUES
(140, 'Dynamite', 199),
(140, 'Life Goes On', 223),
(141, 'Butter', 167),
(141, 'Permission to Dance', 188),
(142, 'Spring Day', 274),
(142, 'Blood Sweat & Tears', 229);

-- Exo (Artist ID: 47) - Album IDs 143-145
INSERT INTO tracks (album_id, Name, duration) VALUES
(143, 'Dont Fight The Feeling', 246),
(143, 'Ko Ko Bop', 203),
(144, 'Obsession', 209),
(144, 'Love Shot', 197),
(145, 'The War', 197),
(145, 'Ko Ko Bop', 203);

-- Twice (Artist ID: 48) - Album IDs 146-148
INSERT INTO tracks (album_id, Name, duration) VALUES
(146, 'Scientist', 201),
(146, 'The Feels', 207),
(147, 'I Cant Stop Me', 198),
(147, 'Cry For Me', 200),
(148, 'Alcohol-Free', 185),
(148, 'Perfect World', 202);

-- Got7 (Artist ID: 49) - Album IDs 149-151
INSERT INTO tracks (album_id, Name, duration) VALUES
(149, 'Breath', 201),
(149, 'Last Piece', 204),
(150, 'Not By The Moon', 202),
(150, 'Breath', 201),
(151, 'Lullaby', 199),
(151, 'You Calling My Name', 205);

-- Red Velvet (Artist ID: 50) - Album IDs 152-154
INSERT INTO tracks (album_id, Name, duration) VALUES
(152, 'Queendom', 210),
(152, 'Psycho', 199),
(153, 'Feel My Rhythm', 206),
(153, 'Psycho', 199),
(154, 'Bad Boy', 186),
(154, 'Red Flavor', 189);

-- NCT (Artist ID: 51) - Album IDs 155-157
INSERT INTO tracks (album_id, Name, duration) VALUES
(155, 'Sticker', 189),
(155, 'Favorite (Vampire)', 228),
(156, 'Resonance', 206),
(156, '90s Love', 206),
(157, 'Kick Back', 197),
(157, 'Make A Wish (Birthday Song)', 189);

-- Seventeen (Artist ID: 52) - Album IDs 158-160
INSERT INTO tracks (album_id, Name, duration) VALUES
(158, 'Rock With You', 204),
(158, 'Ready to Love', 210),
(159, 'HOME;RUN', 206),
(159, 'Left & Right', 187),
(160, 'Rock With You', 204),
(160, 'Ready to Love', 210);


-- IU (Artist ID: 53) - Album IDs 161-163
INSERT INTO tracks (album_id, Name, duration) VALUES
(161, 'Coin', 212),
(161, 'Strawberry Moon', 198),
(162, 'LILAC', 208),
(162, 'Celebrity', 194),
(163, 'Palette', 213),
(163, 'Through the Night', 191);

-- Monsta X (Artist ID: 54) - Album IDs 164-166
INSERT INTO tracks (album_id, Name, duration) VALUES
(164, 'One of a Kind', 206),
(164, 'Gambler', 204),
(165, 'Love Killa', 208),
(165, 'FANTASIA', 203),
(166, 'All About Luv', 197),
(166, 'You Cant Hold My Heart', 204);

-- Jackson Wang (Artist ID: 55) - Album IDs 167-169
INSERT INTO tracks (album_id, Name, duration) VALUES
(167, 'Mirrors', 199),
(167, 'LMLY (Leave Me Loving You)', 184),
(168, 'Bullet to the Heart', 190),
(168, '100 Ways', 191),
(169, 'Different Game', 205),
(169, 'DWAY!', 176);

-- Stray Kids (Artist ID: 56) - Album IDs 170-172
INSERT INTO tracks (album_id, Name, duration) VALUES
(170, 'Thunderous', 200),
(170, 'MANIAC', 193),
(171, 'NOEASY', 204),
(171, 'DOMINO', 200),
(172, 'IN生 (In Life)', 206),
(172, 'Back Door', 205);

-- IU (Artist ID: 57) - Album IDs 173-175
INSERT INTO tracks (album_id, Name, duration) VALUES
(173, 'Coin', 212),
(173, 'Strawberry Moon', 198),
(174, 'LILAC', 208),
(174, 'Celebrity', 194),
(175, 'Palette', 213),
(175, 'Through the Night', 191);

-- Jay Park (Artist ID: 58) - Album IDs 176-178
INSERT INTO tracks (album_id, Name, duration) VALUES
(176, 'The Road Less Traveled', 204),
(176, 'V', 212),
(177, 'Ask Bout Me', 199),
(177, 'YACHT (k) feat. Sik-K', 221),
(178, 'Everything You Wanted', 195),
(178, 'Me Like Yuh', 203);

-- Tyla (Artist ID: 59) - Album IDs 179-181
INSERT INTO tracks (album_id, Name, duration) VALUES
(179, "Gettin' Late", 187),
(179, 'Sho Me', 204),
(180, 'Naked', 179),
(180, 'Good Life', 191),
(181, 'Deeper', 193),
(181, 'I Think Youre Awesome', 194);


                   -- PLAYLIST --
INSERT INTO playlists (playlist_id, name, user_id )
 VALUES
(1, 'Favorites Mix',  1),
(2, 'Chill Vibes', 2),
(3, 'Workout Jams', 3),
(4, 'Road Trip Tunes', 4),
(5, 'Study Playlist', 5),
(6, 'Throwback Hits', 1),
(7, 'Relaxation Station', 6),
(8, 'Indie Gems', 7),
(9, 'Party Anthems', 9),
(10, 'Soulful Sounds', 11),
(11, 'Rock Classics', 12),
(12, 'EDM Extravaganza', 13),
(13, 'Country Hits', 15),
(14, 'R&B Grooves', 12),
(15, 'Jazz Fusion', 15),
(16, 'Hip-Hop Heat', 20),
(17, 'Electronic Beats', 1),
(18, 'Alternative Waves', 3),
(19, 'Pop Party', 18),
(20, 'Acoustic Bliss', 17);



          -- PLAYLIST_TRACKS
ALTER TABLE playlist_tracks
ADD COLUMN Volume_order INT;


-- Insert tracks into Playlist_Tracks with order
INSERT INTO playlist_tracks (playlist_id, track_id, volume_order) VALUES
-- Favorites Mix
(1, 1, 1),
(1, 2, 2),
-- Chill Vibes
(2, 3, 1),
(2, 4, 2),
-- Workout Jams
(3, 5, 1),
(3, 6, 2),
-- Road Trip Tunes
(4, 7, 1),
(4, 8, 2),
-- Study Playlist
(5, 9, 1),
(5, 10, 2),
-- Throwback Hits
(6, 11, 1),
(6, 12, 2),
-- Relaxation Station
(7, 15, 1),
(7, 16, 2),
-- Indie Gems
(8, 17, 1),
(8, 18, 2),
-- Party Anthems
(9, 19, 1),
(9, 20, 2),
-- Soulful Sounds
(10, 21, 1),
(10, 22, 2),
-- Rock Classics
(11, 23, 1),
(11, 24, 2),
-- EDM Extravaganza
(12, 25, 1),
(12, 26, 2),
-- Country Hits
(13, 27, 1),
(13, 28, 2),
-- R&B Grooves
(14, 29, 1),
(14, 30, 2),
-- Jazz Fusion
(15, 31, 1),
(15, 32, 2),
-- Hip-Hop Heat
(16, 33, 1),
(16, 34, 2),
-- Electronic Beats
(17, 35, 1),
(17, 36, 2),
-- Alternative Waves
(18, 37, 1),
(18, 38, 2),
-- Pop Party
(19, 39, 1),
(19, 40, 2),
-- Acoustic Bliss
(20, 41, 1),
(20, 42, 2);

           -- MORE PLAYLIST_TRACKS --
INSERT INTO playlist_tracks (playlist_id, track_id, volume_order) VALUES
-- Soulful Sounds
(10, 23, 3),
(10, 24, 4),
-- Rock Classics
(11, 25, 3),
(11, 26, 4),
-- EDM Extravaganza
(12, 27, 3),
(12, 28, 4),
-- Country Hits
(13, 29, 3),
(13, 30, 4),
-- R&B Grooves
(14, 31, 3),
(14, 32, 4),
-- Jazz Fusion
(15, 33, 3),
(15, 34, 4),
-- Hip-Hop Heat
(16, 35, 3),
(16, 36, 4),
-- Electronic Beats
(17, 37, 3),
(17, 38, 4),
-- Alternative Waves
(18, 39, 3),
(18, 40, 4),
-- Pop Party
(19, 41, 3),
(19, 42, 4),
-- Acoustic Bliss
(20, 43, 3),
(20, 44, 4);



                -- FOLLOWERS --
INSERT INTO followers (user_id, artist_id) VALUES
(1, 1), (1, 11), (1, 21), (1, 31), (1, 41), (1, 51),
(2, 2), (2, 12), (2, 22), (2, 32), (2, 42), (2, 52),
(3, 3), (3, 13), (3, 23), (3, 33), (3, 43), (3, 53),
(4, 4), (4, 14), (4, 24), (4, 34), (4, 44), (4, 54),
(5, 5), (5, 15), (5, 25), (5, 35), (5, 45), (5, 55),
(6, 6), (6, 16), (6, 26), (6, 36), (6, 46), (6, 56),
(7, 7), (7, 17), (7, 27), (7, 37), (7, 47), (7, 57),
(8, 8), (8, 18), (8, 28), (8, 38), (8, 48), (8, 58),
(9, 9), (9, 19), (9, 29), (9, 39), (9, 49), (9, 59),
(10, 10), (10, 20), (10, 30), (10, 40), (10, 50), (10, 60),
(11, 1), (11, 12), (11, 23), (11, 34), (11, 45), (11, 56),
(12, 2), (12, 13), (12, 24), (12, 35), (12, 46), (12, 57),
(13, 3), (13, 14), (13, 25), (13, 36), (13, 47), (13, 58),
(14, 4), (14, 15), (14, 26), (14, 37), (14, 48), (14, 59),
(15, 5), (15, 16), (15, 27), (15, 38), (15, 49), (15, 60),
(16, 6), (16, 17), (16, 28), (16, 39), (16, 50), (16, 51),
(17, 7), (17, 18), (17, 29), (17, 40), (17, 51), (17, 52),
(18, 8), (18, 19), (18, 30), (18, 41), (18, 52), (18, 53),
(19, 9), (19, 20), (19, 30), (19, 42), (19, 53), (19, 54),
(20, 10), (20, 11), (20, 32), (20, 43), (20, 54), (20, 55);


-- Insert more mixed --
INSERT INTO followers (user_id, artist_id) VALUES
(11, 14), (11, 25), (11, 36), (11, 47), (11, 58), (11, 59),
(12, 15), (12, 26), (12, 37), (12, 48), (12, 59), (12, 60),
(13, 16), (13, 27), (13, 38), (13, 49), (13, 60), (13, 51),
(14, 17), (14, 28), (14, 39), (14, 50), (14, 51), (14, 52),
(15, 18), (15, 29), (15, 40), (15, 51), (15, 52), (15, 53),
(16, 19), (16, 30), (16, 41), (16, 52), (16, 53), (16, 54),
(17, 20), (17, 31), (17, 42), (17, 53), (17, 54), (17, 55),
(18, 1), (18, 32), (18, 43), (18, 54), (18, 55), (18, 56),
(19, 2), (19, 33), (19, 44), (19, 55), (19, 56), (19, 57),
(20, 3), (20, 34), (20, 45), (20, 56), (20, 57), (20, 58);

                               -- More --
INSERT INTO followers (user_id, artist_id) VALUES
-- Additional mixed values
(11, 5), (11, 16), (11, 27), (12, 8), (12, 19), (12, 30),
(13, 11), (13, 22), (13, 33), (14, 14), (14, 25), (14, 36),
(15, 17), (15, 28), (15, 39), (16, 20), (16, 31), (16, 42),
(17, 3), (17, 14), (17, 25), (18, 6), (18, 17), (18, 28);



                       -- INSERT RANDOM LIKES --
INSERT INTO likes (user_id, track_id, like_date_time)
VALUES
-- User 1 liking a random Track at a specific time
(1, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 1 liking another random Track at a different time
(1, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 2 liking a random Track at a specific time
(2, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 2 liking another random Track at a different time
(2, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 3 liking a random Track at a specific time
(3, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 3 liking another random Track at a different time
(3, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 4 liking a random Track at a specific time
(4, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 4 liking another random Track at a different time
(4, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),

(5, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(5, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 6
(6, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(6, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 7
(7, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(7, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 8
(8, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(8, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 9
(9, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(9, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 10
(10, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(10, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 11
(11, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(11, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 12
(12, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(12, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 13
(13, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(13, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 14
(14, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(14, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 15
(15, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(15, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 16
(16, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(16, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 17
(17, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(17, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 18
(18, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(18, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 19
(19, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(19, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
-- User 20
(20, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY),
(20, FLOOR(RAND() * 382) + 1, NOW() - INTERVAL FLOOR(RAND() * 30) DAY)
ON DUPLICATE KEY UPDATE like_date_time = NOW();



               -- UPDATE LIKE TABLE --

UPDATE likes
SET like_date_time = NOW() - INTERVAL FLOOR(RAND() * 30) DAY
WHERE user_id IN ( 12, 13, 14,15, 16, 17, 18, 19, 20) AND track_id BETWEEN 1 AND 200;

UPDATE likes
SET like_date_time = NOW() - INTERVAL FLOOR(RAND() * 30) DAY
WHERE user_id IN (1, 2, 3, 4, 5, 6, 7, 8, 19, 20) AND track_id BETWEEN 200 and 300;

UPDATE likes
SET like_date_time = NOW() - INTERVAL FLOOR(RAND() * 30) DAY
WHERE user_id IN (7, 8, 9, 10, 11, 12, 13, 20) AND track_id BETWEEN 250 AND 350;




                                                     -- QUERIES --
SELECT * FROM users;
SELECT * FROM artists;
SELECT * FROM albums;
SELECT *  FROM tracks;
SELECT * FROM playlists;
SELECT * FROM playlist_tracks;
SELECT * FROM followers;
SELECT * FROM likes;

SELECT * FROM users WHERE first_name = 'Bob';


SELECT first_name AS artist_name , genre FROM artists 
WHERE 
genre LIKE 'K%'
ORDER BY genre;


SELECT genre, GROUP_CONCAT(CONCAT(first_name, ' ', last_name) 
ORDER BY first_name, last_name) 
AS artists
FROM artists
GROUP BY genre
ORDER BY genre;

SELECT First_Name, Last_Name, Email, Date_of_Birth
FROM Users
WHERE Date_of_Birth > '2000-01-01' AND Date_of_Birth > '1990-01-01'
ORDER BY Date_of_Birth;



SELECT 
  CONCAT(UPPER(First_Name), ' ', UPPER(Last_Name)) AS Flipped_Names
FROM Users;

                                                     
                       
SELECT tracks.track_id AS track_id  ,CONCAT(artists.first_name,' ', artists.last_name) AS name, 
albums.name AS albums, tracks.name AS songs
FROM artists
JOIN albums ON artists.artist_id = albums.artist_id
JOIN tracks ON albums.album_id = tracks.album_id;

              -- RETRIEVE THE NAME OF USERS AND ALL THE ARTIST THEY ARE FOLLOWING --
SELECT users.user_id,
 CONCAT(users.first_name, ' ', users.last_name)AS user_name,
 GROUP_CONCAT(artists.first_name, ' ', artists.last_name) artists_followed
FROM users
JOIN
  followers ON users.user_id = followers.user_id
JOIN
  artists ON followers.artist_id = artists.artist_id
GROUP BY
  users.user_id, user_name;
  
                      -- NAME OF USER , THEIR PLAYLIST AND TRACKS IN IT --
 SELECT CONCAT(users.first_name, ' ', users.last_name)AS User_name,
 GROUP_CONCAT((playlists.name)) AS Playlist_name, GROUP_CONCAT(tracks.name) AS Tracks_in_playlist
 FROM users
 JOIN playlists ON users.user_id = playlists.user_id
 JOIN playlist_tracks ON playlists.playlist_id = playlist_tracks.playlist_id
 JOIN tracks ON playlist_tracks.track_id = tracks.track_id
 GROUP BY users.user_id, User_name;
 
 
 
        -- RETRIEVE THE NAME OF USERS AND THE TRACKS THEY LIKED --
SELECT CONCAT(users.first_name, ' ', users.last_name)AS User_name, GROUP_CONCAT(tracks.name) AS Tracks_liked
FROM users
JOIN likes ON users.user_id = likes.user_id
JOIN tracks ON likes.track_id = tracks.track_id
GROUP BY users.user_id, User_name;


                -- RETRIEVE NAME OF ARTIST AND THE TRACKS IN ALBUM RELEASED LAST 5 YEARS --
SELECT CONCAT(artists.first_name,' ', artists.last_name) AS artist_name, albums.name AS Album_in_the_last_5years, 
GROUP_CONCAT(tracks.name) AS Songs
FROM artists
JOIN albums ON artists.artist_id = albums.artist_id
JOIN tracks ON albums.album_id = tracks.album_id
WHERE albums.release_date >= DATE_SUB(CURDATE(), INTERVAL 5 YEAR)
GROUP BY artists.artist_id, albums.album_id;

                    -- FOLLOWERS COUNT QUERY --
SELECT a.artist_id,CONCAT(a.first_name, ' ', a.last_name) AS artist_name, COUNT(f.user_id) AS Followers_Count
FROM artists a
JOIN followers f ON a.artist_id = f.artist_id
GROUP BY a.artist_id, artist_name
ORDER BY Followers_Count DESC;


                    -- RETRIEVE THE NAME OF A USER AND ALL THE PLAYLIST THAT HAVE MORE THAN 2 TRACKS --
SELECT CONCAT(users.first_name, ' ', users.last_name)AS User_name, playlists.name AS Playlist_Name, COUNT(tracks.track_id) AS Track_Count
FROM users
JOIN playlists ON users.user_id = playlists.user_id
JOIN playlist_tracks ON playlists.playlist_id = playlist_tracks.playlist_id
JOIN tracks ON playlist_tracks.track_id = tracks.track_id
GROUP BY User_name, Playlists.name
HAVING COUNT(tracks.track_id) >= 2
ORDER BY Track_Count  DESC;



                   --                               --
SELECT tracks.track_id, 
	CONCAT(tracks.Name, ' by ', CONCAT(artists.first_name, ' ' , artists.last_name)) 
	AS Song_Display, albums.name 
	AS album_name
FROM tracks
JOIN albums ON tracks.album_id = albums.album_id
JOIN artists ON albums.artist_id = artists. artist_id;




                        -- MOST POPULAR SONG --
SELECT tracks.name AS popular_songs, COUNT(likes.track_id) AS like_count
FROM tracks
LEFT JOIN likes ON tracks.track_id = likes.track_id
GROUP BY tracks.track_id, tracks.name
ORDER BY like_count DESC;

CREATE TABLE users_song
(
	user_id INT,
    song_id INT,
    play_date DATE NOT NULL,
    PRIMARY KEY (user_id, song_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (song_id) REFERENCES tracks(track_id)
    );
                       -- VIEW --
CREATE VIEW Track_Details_View AS
SELECT
    al.album_id,CONCAT(a.first_name, ' ', a.last_name) AS artist_name, 
    (
		SELECT GROUP_CONCAT(DISTINCT name ORDER BY name)
        FROM albums
        WHERE albums.album_id = al.album_id
	)AS album_names, t.name AS track_name, t.duration,
    al.release_date
FROM
    tracks t
JOIN
    albums al ON t.album_id = al.album_id
JOIN
    artists a ON al.artist_id = a.artist_id
GROUP BY al.album_id, t.track_id;
 
    
SELECT * FROM Track_Details_View;

DROP VIEW Track_Details_View;
    
                -- VIEW --
CREATE VIEW User_playlists_View AS
SELECT
    u.user_id,
   CONCAT(u.first_name, ' ', u.last_name)AS User_name,
    p.playlist_id,
    p.name AS playlist_name,
    COUNT(pt.track_id) AS total_tracks
FROM
    users u
JOIN playlists p ON u.user_id = p.user_id
LEFT JOIN playlist_tracks pt ON p.playlist_id = pt.playlist_id
GROUP BY
    u.user_id, User_name, p.playlist_id, p.name;

DROP VIEW  Popular_Artists_View;

SELECT * FROM User_playlists_View;

                         -- VIEW --
CREATE VIEW Popular_Artists_View AS
SELECT
    a.artist_id,
    CONCAT(a.first_name,' ', a.last_name) AS artist_name,
    COUNT(f.user_id) AS follower_count
FROM
    artists a
LEFT JOIN followers f ON a.artist_id = f.artist_id
GROUP BY
    a.artist_id, artist_name
ORDER BY follower_count DESC;
    
SELECT * FROM Popular_Artists_View;


DELIMITER $$
CREATE PROCEDURE get_user_info_proc(IN p_first_name VARCHAR(50))
BEGIN
    DECLARE user_id INT;

    -- Try to find the user by exact match (case-insensitive)
    SELECT user_id INTO user_id
    FROM users
    WHERE LOWER(first_name) = LOWER(p_first_name)
    LIMIT 1;

    -- Debugging message
    SELECT CONCAT('Debug: User ID found: ', user_id) AS DebugMessage;

    -- Final check and return user information
    IF user_id IS NOT NULL THEN
        -- User information
        SELECT * FROM users WHERE user_id = user_id;

        -- User's playlists
        SELECT playlists.playlist_id, playlists.name AS playlist_name
        FROM playlists
        WHERE playlists.user_id = user_id;

        -- User's date of birth
        SELECT date_of_birth FROM users WHERE user_id = user_id;

        -- Songs liked by the user's playlists
        SELECT tracks.track_id, tracks.name AS track_name
        FROM users
        JOIN playlists ON users.user_id = playlists.user_id
        JOIN playlist_tracks ON playlists.playlist_id = playlist_tracks.playlist_id
        JOIN tracks ON playlist_tracks.track_id = tracks.track_id
        WHERE users.user_id = user_id;

    ELSE
        SELECT 'Debug: User not found.' AS DebugMessage;
    END IF;
END $$
DELIMITER ;



CALL get_user_info_proc('Bob');

SELECT * FROM users WHERE first_name = 'Bob';
CALL get_user_info_proc('Bob');

SELECT * FROM get_user_info_proc;


CALL get_user_info_proc('Bob');

 DROP PROCEDURE  get_user_info_proc;
              
  
  ALTER TABLE artists
  CHANGE COLUMN name first_name VARCHAR(50) NOT NULL;
  
  ALTER TABLE artists
  ADD COLUMN last_name VARCHAR(50) NOT NULL;
  
  ALTER TABLE artists
  MODIFY COLUMN last_name VARCHAR(50) NOT NULL AFTER first_name;
  
 
  
  SELECT * FROM albums;
  
ALTER TABLE users
ADD COLUMN User_Type VARCHAR(10) NOT NULL DEFAULT 'regular';

UPDATE users
SET User_Type = 'premium'
WHERE user_id IN (2,4,6, 8, 10, 12, 14, 16, 18, 20);
 
SELECT * FROM users
WHERE User_Type = 'premium';

DELIMITER $$
CREATE PROCEDURE get_user_playlists(IN userId INT)
BEGIN
    SELECT * FROM playlists WHERE user_id = userId;
END $$
DELIMITER ;

CALL get_user_playlists(18);

DELIMITER $$
CREATE FUNCTION Calculate_Playlist_Duration(playlistId INT) RETURNS INT  DETERMINISTIC
BEGIN
    DECLARE totalDuration INT;
    SELECT SUM(duration) INTO totalDuration FROM tracks WHERE track_id IN 
    (SELECT track_id FROM playlist_tracks WHERE playlist_id = playlistId);
    RETURN totalDuration;
END $$
DELIMITER ;

-- Get the total duration of tracks for playlist --
SELECT Calculate_Playlist_Duration(20) AS total_duration;


DROP PROCEDURE  get_user_playlists;
DROP FUNCTION Calculate_Playlist_Duration;