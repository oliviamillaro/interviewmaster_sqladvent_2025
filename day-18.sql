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

WITH date_ranges AS ( 
  SELECT 
    subject, 
    MIN(quiz_date) AS first_quiz_date, 
    MAX(quiz_date) AS last_quiz_date 
  FROM daily_quiz_scores 
  GROUP BY subject
)
SELECT
  r.subject,
  r.first_quiz_date,
  d1.score AS first_score,
  r.last_quiz_date,
  d2.score AS last_score
FROM date_ranges r
JOIN 
  daily_quiz_scores d1 ON r.subject = d1.subject AND d1.quiz_date = r.first_quiz_date
JOIN 
  daily_quiz_scores d2 ON r.subject = d2.subject AND d2.quiz_date = r.last_quiz_date
