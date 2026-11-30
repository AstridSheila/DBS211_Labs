CREATE TABLE L5_MOVIES(
    m_id INT,
    title VARCHAR(35) CONSTRAINT movie_title_nn NOT NULL,
    release_year INT CONSTRAINT movie_year_nn NOT NULL,
    director INT CONSTRAINT movie_dir_nn NOT NULL,
    score NUMBER(3,2),
    CONSTRAINT pk_movies_id PRIMARY KEY(m_id),
    CONSTRAINT ck_movie_score CHECK(score > 0 AND score <= 5)
);
    
CREATE TABLE L5_ACTORS(
    a_id INT,
    first_name VARCHAR(20) CONSTRAINT actor_fname_nn NOT NULL,
    last_name VARCHAR(30) CONSTRAINT actor_lname_nn NOT NULL,
    CONSTRAINT pk_actor PRIMARY KEY(a_id)
);

CREATE TABLE L5_CASTINGS(
    movie_id INT,
    actor_id INT,
    CONSTRAINT pk_casting PRIMARY KEY(movie_id, actor_id),
    CONSTRAINT fk_casting_movie FOREIGN KEY(movie_id) REFERENCES L5_MOVIES(m_id),
    CONSTRAINT fk_casting_actor FOREIGN KEY(actor_id) REFERENCES L5_ACTORS(a_id)
);

CREATE TABLE L5_DIRECTORS(
    director_id INT CONSTRAINT pk_director PRIMARY KEY,
    first_name VARCHAR(20) CONSTRAINT director_fname_nn NOT NULL,
    last_name VARCHAR(30)CONSTRAINT director_lname_nn NOT NULL
);

ALTER TABLE L5_MOVIES
    ADD CONSTRAINT fk_movies_director FOREIGN KEY(director) REFERENCES L5_DIRECTORS(director_id);
    
ALTER TABLE L5_MOVIES
    ADD CONSTRAINT uk_movies_title UNIQUE(title);