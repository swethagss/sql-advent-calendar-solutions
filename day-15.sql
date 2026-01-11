-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

WITH CTE as(select log_date, mischief_score, 
  LAG(mischief_score) OVER(order by log_date)
  as prev_score
from grinch_mischief_log)

select log_date, 
  mischief_score-prev_score as points_inc_dec
from CTE 
where prev_score IS NOT NULL
