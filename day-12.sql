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

WITH max_count as (select nu.user_id, DATE(nm.sent_at) as msg_sent, 
  count(nm.message_id) as msg_cnt
from npn_users nu JOIN npn_messages nm
ON nu.user_id = nm.sender_id
group by nm.sender_id, DATE(nm.sent_at)),

rnk_users as(
select user_id, msg_sent, msg_cnt,
RANK() OVER(partition by msg_sent order by msg_cnt DESC) as rnk
from max_count
)

select user_id, msg_sent, msg_cnt from rnk_users
where rnk = 1;
