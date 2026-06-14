-- Student Cheating Dataset Analysis

-- 1) Cheating Analysis
SELECT
    cheated,
    COUNT(*) AS total_students
FROM student_cheating_dataset
GROUP BY cheated;

-- 2) Penalty Distribution
SELECT
    AVG(penalty_points) AS average_penalty_points,
    MIN(penalty_points) AS minimum_penalty_points,
    MAX(penalty_points) AS maximum_penalty_points
FROM student_cheating_dataset;

-- 3) Behavior and Cheating
SELECT TOP 1
    student_behavior,
    COUNT(*) AS frequency
FROM student_cheating_dataset
WHERE caught_cheating = 1
GROUP BY student_behavior
ORDER BY frequency DESC;

-- 4) Proctor Impact
SELECT
    proctor_present,
    COUNT(*) AS students_cheated
FROM student_cheating_dataset
WHERE cheated = 1
GROUP BY proctor_present;

-- 5) Subject-Wise Cheating Rates
SELECT
    subject,
    ROUND(100.0 * SUM(CASE WHEN cheated = 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS cheating_percentage
FROM student_cheating_dataset
GROUP BY subject
ORDER BY cheating_percentage DESC;
