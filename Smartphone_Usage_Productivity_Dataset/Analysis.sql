SELECT *
FROM smartphone_usage_productivity
WHERE User_ID IS NOT NULL;


-- Is there a relationship between total daily smartphone usage time and work productivity score?
-- This tests whether screen time negatively impacts performance.
SELECT
    CASE
        WHEN Daily_Phone_Hours < 2 THEN '0-2h'
        WHEN Daily_Phone_Hours < 4 THEN '2-4h'
        WHEN Daily_Phone_Hours < 6 THEN '4-6h'
        ELSE '6h+'
    END AS usage_bucket,
    AVG(Work_Productivity_Score) AS avg_productivity,
    COUNT(*) AS users
FROM smartphone_usage_productivity
GROUP BY usage_bucket
ORDER BY usage_bucket;

-- Does sleep duration affect productivity?
SELECT
    CASE
        WHEN Sleep_Hours < 5 THEN '<5h'
        WHEN Sleep_Hours < 6 THEN '5-6h'
        WHEN Sleep_Hours < 7 THEN '6-7h'
        WHEN Sleep_Hours < 8 THEN '7-8h'
        ELSE '8h+'
    END AS sleep_bucket,
    AVG(Work_Productivity_Score) AS avg_productivity,
    COUNT(*) AS users
FROM smartphone_usage_productivity
GROUP BY sleep_bucket
ORDER BY sleep_bucket;

-- Users sleeping more than 8 hours show slightly higher productivity, 
-- but overall productivity remains stable across sleep ranges, 
-- indicating sleep duration alone 
-- is not a strong predictor of productivity in this dataset.

-- Which occupation consume the most daily screen time?
SELECT 
	Occupation,
    ROUND(AVG(Daily_Phone_Hours), 2) AS avg_daily_usage,
    RANK() OVER (ORDER BY AVG(Daily_Phone_Hours) DESC) AS usage_rank,
    COUNT(*) AS users
FROM smartphone_usage_productivity
WHERE Occupation IS NOT NUll
GROUP BY Occupation;



-- Do heavy phone users report higher stress levels?
-- Does more phone usage correlate with higher stress levels?
SELECT 
	CASE
		WHEN Daily_Phone_Hours < 2 THEN 'Low'
        WHEN Daily_Phone_Hours <4 THEN 'Moderate'
        WHEN Daily_Phone_Hours < 6 THEN 'High'
        ELSE 'Very High'
	END AS usage_level,
    AVG(Stress_Level) as avg_stress,
    COUNT(*) AS users
FROM smartphone_usage_productivity
GROUP BY usage_level
ORDER BY usage_level;



-- Which age group has the highest smartphone usage?
-- Which demographic is most engaged with smartphones?

SELECT 
	CASE 
		WHEN Age < 20 THEN 'Teen'
        WHEN Age < 30 THEN '20s'
        WHEN Age < 40 THEN '30s'
        WHEN Age < 50 THEN '40s'
        ELSE '50+'
	END AS age_group,
    ROUND(AVG(Daily_Phone_Hours), 2)
    AS avg_usage,
    COUNT(*) AS users
FROM smartphone_usage_productivity
GROUP BY age_group
ORDER BY avg_usage DESC;



-- Which gender has the highest smartphone usage?
-- Which gender is most engaged with smartphones?

SELECT 
	Gender,
    ROUND(AVG(Daily_Phone_Hours), 2)
    AS avg_usage,
    COUNT(*) AS users
FROM smartphone_usage_productivity
GROUP BY Gender
ORDER BY avg_usage DESC;


-- Interaction analysis: Sleep + Phone Usage vs Productivity

-- Does poor sleep combined with heavy phone usage reduce productivity?
SELECT
    CASE
        WHEN Sleep_Hours < 6 THEN 'Low Sleep'
        WHEN Sleep_Hours < 8 THEN 'Normal Sleep'
        ELSE 'High Sleep'
    END AS sleep_group,
    
    CASE
        WHEN Daily_Phone_Hours < 3 THEN 'Low Usage'
        WHEN Daily_Phone_Hours < 6 THEN 'Medium Usage'
        ELSE 'Heavy Usage'
    END AS usage_group,

    AVG(Work_Productivity_Score) AS avg_productivity,
    COUNT(*) AS users

FROM smartphone_usage_productivity
GROUP BY sleep_group, usage_group
ORDER BY sleep_group, usage_group;


