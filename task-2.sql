#add comment
INSERT INTO comments (content, user_id, post_id)
VALUES ('this is new comment', 3, 2);


#update post title 
UPDATE posts
SET title = 'React for Beginners'
WHERE post_id = 5;

#delete comment 
DELETE FROM comments
WHERE comment_id = 6;

#num of comments for each post
SELECT p.post_id, p.title, COUNT(c.comment_id) AS comment_count
FROM posts AS p
LEFT JOIN comments AS c
  ON p.post_id = c.post_id
GROUP BY p.post_id, p.title;


#Retrieve all posts with  username and the post’s categories
SELECT
  p.post_id,
  p.title,
  p.content,
  u.username ,
  GROUP_CONCAT(c.name SEPARATOR ', ') AS categories
FROM posts AS p
JOIN users AS u
  ON p.user_id = u.user_id
LEFT JOIN post_category AS pc
  ON p.post_id = pc.post_id
LEFT JOIN categories AS c
  ON pc.category_id = c.category_id
GROUP BY p.post_id, p.title, p.content, u.username;

