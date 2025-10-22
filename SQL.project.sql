CREATE DATABASE fitness_tracker;
USE fitness_tracker;


#Users
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  age INT,
  gender VARCHAR(10),
  weight_kg DECIMAL(5,2),
  height_cm DECIMAL(5,2),
  email VARCHAR(100) DEFAULT 'not_provided@example.com'
);

#workout
CREATE TABLE workout (
  workout_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  workout_date DATE,
  duration_min INT,
  intensity_level VARCHAR(20),
  workout_type VARCHAR(50),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

#exercises
CREATE TABLE exercises (
  exercise_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  category VARCHAR(50) DEFAULT 'General',
  muscle_group VARCHAR(50),
  difficulty_level VARCHAR(20)
);

#workout_exercises
CREATE TABLE workout_exercises (
  workout_id INT,
  exercise_id INT,
  sets INT,
  reps INT,
  rest_sec INT,
  FOREIGN KEY (workout_id) REFERENCES workout(workout_id),
  FOREIGN KEY (exercise_id) REFERENCES exercises(exercise_id)
);

#calories
CREATE TABLE calories (
  workout_id INT PRIMARY KEY,
  calories_burned INT,
  steps_taken INT,
  heart_rate_avg INT,
  FOREIGN KEY (workout_id) REFERENCES workout(workout_id)
);

#progress
CREATE TABLE progress (
  progress_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  date DATE,
  weight_kg DECIMAL(5,2),
  bmi DECIMAL(5,2),
  body_fat_percent DECIMAL(5,2),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

# routines
CREATE TABLE routines (
  routine_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  goal VARCHAR(100),
  duration_weeks INT,
  intensity VARCHAR(20),
  focus_area VARCHAR(50)
);

# users
INSERT INTO users (name, age, gender, weight_kg, height_cm) VALUES
('Arjun', 28, 'Male', 72.5, 175),
('Priya', 32, 'Female', 60.0, 165),
('Rahul', 25, 'Male', 80.0, 180),
('Sneha', 30, 'Female', 55.0, 160),
('Vikram', 35, 'Male', 85.0, 178),
('Anjali', 27, 'Female', 58.0, 162),
('Karan', 29, 'Male', 76.0, 170),
('Meera', 31, 'Female', 62.0, 168),
('Ravi', 26, 'Male', 70.0, 172),
('Divya', 33, 'Female', 65.0, 166);

# workout
INSERT INTO workout (user_id, workout_date, duration_min, intensity_level) VALUES
(1, '2025-10-01', 45, 'High'),
(2, '2025-10-01', 60, 'Low'),
(3, '2025-10-02', 30, 'Medium'),
(4, '2025-10-03', 40, 'High'),
(5, '2025-10-04', 20, 'High'),
(6, '2025-10-05', 60, 'Low'),
(7, '2025-10-06', 50, 'High'),
(8, '2025-10-07', 45, 'Low'),
(9, '2025-10-08', 35, 'Medium'),
(10, '2025-10-09', 25, 'High');

# exercises
INSERT INTO exercises (name, category, muscle_group) VALUES
('Running', 'Cardio', 'Legs'),
('Yoga', 'Flexibility', 'Full Body'),
('Cycling', 'Cardio', 'Legs'),
('Swimming', 'Cardio', 'Full Body'),
('HIIT', 'Strength', 'Full Body'),
('Walking', 'Cardio', 'Legs'),
('Pushups', 'Strength', 'Chest'),
('Squats', 'Strength', 'Legs'),
('Plank', 'Core', 'Abs'),
('Jumping Jacks', 'Cardio', 'Full Body');

# workout_exercises
INSERT INTO workout_exercises (workout_id, exercise_id, sets, reps, rest_sec) VALUES
(1, 1, 1, 10, 60),
(2, 2, 1, 12, 45),
(3, 3, 1, 15, 30),
(4, 4, 1, 20, 60),
(5, 5, 1, 25, 90),
(6, 6, 1, 10, 30),
(7, 7, 3, 15, 60),
(8, 8, 3, 20, 45),
(9, 9, 2, 60, 30),
(10, 10, 2, 50, 30);

# calories
INSERT INTO calories (workout_id, calories_burned, steps_taken, heart_rate_avg)
VALUES
(1, 450, 6000, 145),
(2, 180, 500, 90),
(3, 300, 4000, 130),
(4, 350, 0, 140),
(5, 250, 2000, 155),
(6, 220, 7000, 95),
(7, 500, 6500, 150),
(8, 160, 600, 85),
(9, 320, 4500, 135),
(10, 270, 2500, 160)
AS new
ON DUPLICATE KEY UPDATE
calories_burned = new.calories_burned,
steps_taken = new.steps_taken,
heart_rate_avg = new.heart_rate_avg;

# progress

INSERT INTO progress (user_id, date, weight_kg, bmi) VALUES
(1, '2025-10-01', 72.5, 23.7),
(2, '2025-10-01', 60.0, 22.0),
(3, '2025-10-02', 80.0, 24.7),
(4, '2025-10-03', 55.0, 21.5),
(5, '2025-10-04', 85.0, 26.8),
(6, '2025-10-05', 58.0, 21.9),
(7, '2025-10-06', 76.0, 24.0),
(8, '2025-10-07', 62.0, 22.5),
(9, '2025-10-08', 70.0, 23.6),
(10, '2025-10-09', 65.0, 23.0);

# routines
INSERT INTO routines (name, goal, duration_weeks) VALUES
('Fat Burn', 'Lose Weight', 8),
('Strength Gain', 'Build Muscle', 12),
('Cardio Boost', 'Improve Endurance', 6),
('Flexibility Focus', 'Increase Mobility', 4),
('Core Strength', 'Tone Abs', 10),
('Full Body Blast', 'Overall Fitness', 8),
('Lean Muscle', 'Body Recomposition', 12),
('Recovery Plan', 'Post Injury Rehab', 6),
('Beginner Fit', 'Start Fitness Journey', 4),
('Advanced Athlete', 'Peak Performance', 16);

## WHERE Clause

## Users who are female and under 30
SELECT * FROM users WHERE gender = 'Female' AND age < 30;

## Workouts with high intensity OR duration over 50 minutes
SELECT * FROM workout WHERE intensity_level = 'High' OR duration_min > 50;
--------------------------------------------------------------------------------------------

## ORDER BY
-- Order users by age descending
SELECT * FROM users ORDER BY age DESC;

-- Order workouts by duration ascending
SELECT * FROM workout ORDER BY duration_min ASC;
----------------------------------------------------------------------------------------------

## ALTER TABLE
-- Add a column to track user's fitness level
ALTER TABLE users ADD fitness_level VARCHAR(20);

-- Modify the email column to allow NULL values
ALTER TABLE users MODIFY email VARCHAR(100) DEFAULT 'not_provided@example.com';
-----------------------------------------------------------------------------------------------

## GROUP BY
-- Count workouts per intensity level
SELECT intensity_level, COUNT(*) FROM workout GROUP BY intensity_level;

-- Average calories burned per intensity level
SELECT w.intensity_level, AVG(c.calories_burned)
FROM workout w
JOIN calories c ON w.workout_id = c.workout_id
GROUP BY w.intensity_level;
------------------------------------------------------------------------------------------

## HAVING COUNT
-- Show muscle groups with more than 2 exercises
SELECT muscle_group, COUNT(*) AS total
FROM exercises
GROUP BY muscle_group
HAVING COUNT(*) > 2;

-- Users with more than 1 progress entry
SELECT user_id, COUNT(*) AS progress_count
FROM progress
GROUP BY user_id
HAVING COUNT(*) > 1;
-------------------------------------------------------------------------------

## SUM
-- Total calories burned by all users
SELECT SUM(calories_burned) AS total_calories FROM calories;

-- Total steps taken in all workouts
SELECT SUM(steps_taken) AS total_steps FROM calories;
--------------------------------------------------------------------------------

## AVG
-- Average BMI across all users
SELECT AVG(bmi) AS avg_bmi FROM progress;

-- Average workout duration
SELECT AVG(duration_min) AS avg_duration FROM workout;
-----------------------------------------------------------------------------------

## SELECT COUNT
-- Count total number of users
SELECT COUNT(*) AS total_users FROM users;

-- Count total workouts
SELECT COUNT(*) AS total_workouts FROM workout;
-----------------------------------------------------------------------------------

## MIN
-- Minimum heart rate recorded
SELECT MIN(heart_rate_avg) AS min_heart_rate FROM calories;

-- Minimum weight among users
SELECT MIN(weight_kg) AS min_weight FROM users;
-----------------------------------------------------------------------------------

## MAX
-- Maximum calories burned
SELECT MAX(calories_burned) AS max_calories FROM calories;

-- Maximum workout duration
SELECT MAX(duration_min) AS max_duration FROM workout;
-----------------------------------------------------------------------------------

## UPPERCASE
-- Convert user names to uppercase
SELECT UPPER(name) AS name_upper FROM users;

-- Convert workout intensity to uppercase
SELECT UPPER(intensity_level) AS intensity_upper FROM workout;
-----------------------------------------------------------------------------------

## LOWERCASE
-- Convert user emails to lowercase
SELECT LOWER(email) AS email_lower FROM users;

-- Convert exercise names to lowercase
SELECT LOWER(name) AS exercise_lower FROM exercises;
----------------------------------------------------------------------------------

## DEFAULT
-- Show users with default email
SELECT * FROM users WHERE email = 'not_provided@example.com';

-- Show exercises with default category
SELECT * FROM exercises WHERE category = 'General';
---------------------------------------------------------------------------------

## AUTO_INCREMENT
-- Show next auto-increment value for users
SHOW TABLE STATUS LIKE 'users';

-- Show next auto-increment value for workout
SHOW TABLE STATUS LIKE 'workout';
---------------------------------------------------------------------------------

## LIMIT
-- Show first 5 users
SELECT * FROM users LIMIT 5;

-- Show top 3 workouts by duration
SELECT * FROM workout ORDER BY duration_min DESC LIMIT 3;
---------------------------------------------------------------------------------

## LIMIT with OFFSET
-- Skip first 5 users and show next 5
SELECT * FROM users LIMIT 5 OFFSET 5;

-- Skip top 2 workouts and show next 3
SELECT * FROM workout ORDER BY duration_min DESC LIMIT 3 OFFSET 2;
-----------------------------------------------------------------------------------

## JOINS

# INNER JOIN
-- Join users and workouts
SELECT u.name, w.workout_date, w.duration_min
FROM users u
INNER JOIN workout w ON u.user_id = w.user_id;
-------------------------------------------------------------------------------------

## LEFT JOIN
-- Show all users and their workouts (if any)
SELECT u.name, w.workout_date
FROM users u
LEFT JOIN workout w ON u.user_id = w.user_id;
-------------------------------------------------------------------------------------

## RIGHT JOIN
-- Show all workouts and their users
SELECT w.workout_date, u.name
FROM workout w
RIGHT JOIN users u ON w.user_id = u.user_id;
-------------------------------------------------------------------------------------

## FULL OUTER JOIN (emulated using UNION)
-- Combine LEFT and RIGHT JOIN to simulate FULL OUTER JOIN
SELECT u.name, w.workout_date
FROM users u
LEFT JOIN workout w ON u.user_id = w.user_id
UNION
SELECT u.name, w.workout_date
FROM users u
RIGHT JOIN workout w ON u.user_id = w.user_id;
-----------------------------------------------------------------------------------------