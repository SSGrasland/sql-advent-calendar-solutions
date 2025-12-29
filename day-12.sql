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

WITH daily_counts AS (
  SELECT
    CAST(m.sent_at AS DATE) AS msg_date,
    u.user_id,
    COUNT(*) AS message_count
  FROM npn_users u
  JOIN npn_messages m
    ON u.user_id = m.sender_id
  GROUP BY CAST(m.sent_at AS DATE), u.user_id
),
ranked AS (
  SELECT
    msg_date,
    user_id,
    message_count,
    DENSE_RANK() OVER (
      PARTITION BY msg_date
      ORDER BY message_count DESC
    ) AS daily_rank
  FROM daily_counts
)
SELECT msg_date, user_id, message_count
FROM ranked
WHERE daily_rank = 1
ORDER BY msg_date, user_id;
