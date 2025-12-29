-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH message_count AS ( 
	SELECT 
		sender_id
		, DATE(sent_at) AS message_date
        , COUNT(message_id) AS message_count
        , RANK() 
            OVER(PARTITION BY DATE(sent_at) ORDER BY COUNT(message_id) DESC) AS rank
	FROM npn_messages
GROUP BY sender_id, message_date
) 
SELECT 
  user_name,
  message_count,
  message_date
FROM npn_users
INNER JOIN message_count
  ON user_id = sender_id
WHERE rank = 1;
