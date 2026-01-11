-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH CTE as (
select subject, quiz_date, score,
ROW_NUMBER() OVER(partition by subject order by quiz_date ASC)
as rnk_first,
ROW_NUMBER() OVER(partition by subject order by quiz_date DESC)
as rnk_last
from daily_quiz_scores
)

select subject, quiz_date, score
from CTE
where rnk_first = 1 OR
rnk_last = 1
