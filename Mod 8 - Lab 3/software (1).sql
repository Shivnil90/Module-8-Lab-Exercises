CREATE DATABASE blogging_app_mysql;
USE blogging_app_mysql;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);



CREATE TABLE posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    image VARCHAR(500),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_posts_users
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);





CREATE TABLE likes (
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, post_id),
    CONSTRAINT fk_likes_users
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_likes_posts
        FOREIGN KEY (post_id)
        REFERENCES posts(post_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);





CREATE TABLE comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_users
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_comments_posts
        FOREIGN KEY (post_id)
        REFERENCES posts(post_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);






INSERT INTO users
(username, email, password_hash, full_name)
VALUES
('rahul', 'rahul@example.com', 'hashed_password_123', 'Rahul Sharma'),
('priya', 'priya@example.com', 'hashed_password_456', 'Priya Patel');

SELECT * FROM users;




INSERT INTO posts
(user_id, title, description, image)
VALUES
(
    1,
    'Introduction to Technology',
    'Technology is transforming the way people communicate, learn and work.',
    'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800'
);

SELECT * FROM posts;



INSERT INTO likes (user_id, post_id)
VALUES (2, 1);

SELECT * FROM likes;




INSERT INTO comments
(user_id, post_id, comment_text)
VALUES
(
    2,
    1,
    'This is an informative and useful post!'
);

SELECT * FROM comments;



SELECT * FROM users;

SELECT * FROM posts;

SELECT * FROM likes;

SELECT * FROM comments;




SELECT
    u.username,
    p.title,
    l.created_at AS liked_at
FROM likes l
JOIN users u ON l.user_id = u.user_id
JOIN posts p ON l.post_id = p.post_id;



SELECT
    u.username,
    p.title,
    c.comment_text
FROM comments c
JOIN users u ON c.user_id = u.user_id
JOIN posts p ON c.post_id = p.post_id;


UPDATE posts
SET title = 'Introduction to Modern Technology'
WHERE post_id = 1;

SELECT * FROM posts;

USE blogging_app_mysql;

SELECT * FROM comments;


DELETE FROM comments
WHERE comment_id = 1;


SELECT * FROM comments;
