 USE sakila;
 
 -- USER TABLE --
  CREATE TABLE users(
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(50) NOT NULL UNIQUE,
  date_of_birth DATE
  );
  
  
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
tracks_id INT AUTO_INCREMENT PRIMARY KEY,
album_id INT,
Name VARCHAR(50) NOT NULL,
duration INT NOT NULL,
FOREIGN KEY (album_id) REFERENCES albums(album_id)
);

           -- PLAYLIST TABLE --
CREATE TABLE playlists(
playlist_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
name VARCHAR(50) NOT NULL,
FOREIGN KEY (user_id) REFERENCES users(user_id)
);
   
                -- PLAYLIST_TRACK TABLE --
CREATE TABLE playlist_tracks(
playlist_is INT,
track_id INT,
'Order' INT,
PRIMARY KEY(playlist_id, track_id),
FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id)
FOREIGN KEY (track_id) REFRENCES tracks(track_id)


                       -- FOLLOWERS COUNT --
CREATE TABLE followers(
user_id INT,
artist_id INT,
PRIMARY KEY (user_id, artist_id),
FOREIGN KEY(user_is) REFERENCES users(user_id),
FOREIGN KEY (artist_id) REFERENCES artist(artist_id)
);



                                    -- LIKES TABLE --
CREATE TABLE likes(
user_is INT,
track_id INT,
like_date_time DATETIME ,
PRIMARY KEY (user_id, track_id),
FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (track_id) REFERENCES tracks(track_id)
);       -- 


INSERT INTO artists(
VALUES(

  