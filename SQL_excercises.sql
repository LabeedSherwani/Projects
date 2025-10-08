
/* 1. List all Constructors:
- Retrieve the names of all constructors. */
SELECT DISTINCT(Name) 
FROM sql_exercise1.constructors
ORDER BY Name ASC;
#/



/* 2. Find All Drivers:
- List the names of all drivers in the dataset. */
SELECT CONCAT(GivenName," ", FamilyName) AS Full_name
FROM sql_exercise1.drivers
ORDER BY Full_name;
#/


/* 3. Count the Number of Constructors:
- How many constructors are there in the dataset? 

Answer - 211
*/
SELECT COUNT(DISTINCT(Name)) as Num_of_Drivers
FROM sql_exercise1.constructors;
# SELECT COUNT(DISTINCT(ConstructorID))/


/* 4. Count the Number of Drivers:
- How many drivers are there in the dataset?

Answer - 182
*/
SELECT COUNT(FamilyName) 
FROM sql_exercise1.drivers;
# SELECT COUNT(DISTINCT(DriverID))/


/* 5. List All Races for a Specific Season:
- Retrieve all races that took place in the 2020 season.
*/
SELECT Season, Round, CircuitID
FROM sql_exercise1.results
WHERE Season = 2020;
#/


/* 6. Basic SELECT:
- Retrieve the `Name` and `Nationality` of all constructors.
*/
SELECT Name, Nationality
FROM sql_exercise1.constructors;
#/


/* 7. SELECT with Aliases:
- Retrieve driver `GivenName` and `FamilyName` and alias them as `FirstName` and `LastName`.
*/
SELECT GivenName AS FirstName, FamilyName AS LastName
FROM sql_exercise1.drivers;
#/


/* 8. SELECT Distinct Values:
- Retrieve distinct nationalities of drivers from the `drivers` table.
*/
SELECT DISTINCT(Nationality)
FROM sql_exercise1.drivers
ORDER BY 1;
#/


/* 9. SELECT with Calculated Columns:
- Retrieve the `Position` and `Points` of drivers, and calculate their `PointsPerPosition` (Points divided by Position).
*/
SELECT driverId, SUM(position) AS Position, SUM(points) AS Points, 
ROUND(SUM(Position/Points), 3) AS PointsPerPosition
FROM sql_exercise1.driver_standings
GROUP BY driverId;
#/


/* 10. SELECT with Concatenation:
- Retrieve driver `GivenName` and `FamilyName` concatenated into a single column named `FullName`.
*/
SELECT CONCAT(GivenName, " ", FamilyName) AS FullName
FROM drivers;
#/


/* 11. Basic Filtering:
- Retrieve all races where the `Season` is 2022.
*/
SELECT *
FROM sql_exercise1.results
WHERE Season = 2022;
#/


/* 12. Filtering with Multiple Conditions:
- Retrieve drivers who are either `German` or `British`.
*/
SELECT *
FROM sql_exercise1.drivers
WHERE Nationality IN ('German', 'British')
ORDER BY Nationality;
#/


/* 13. Filtering with LIKE:
- Retrieve all constructors whose name contains 'Ferrari'.
*/
SELECT *
FROM sql_exercise1.constructors
WHERE Name LIKE '%Ferrari%';
-- NOTE when using LIKE remember to use the wildcards 


/* 14. Filtering with IN:
- Retrieve all results where the `ConstructorID` is either 'ferrari' or 'williams'.
*/
SELECT *
FROM sql_exercise1.constructors
WHERE constructorId IN ('ferrari', 'williams');
#/


/* 15. Filtering with Date:
- Retrieve all drivers who were born before 2000.
*/
SELECT *
FROM sql_exercise1.drivers
WHERE DateOfBirth < 2000-01-01
ORDER BY DateOfBirth;
#/


/* 16. Basic Sorting:
- Retrieve all races sorted by `Season` in ascending order.
*/
SELECT *
FROM sql_exercise1.results
ORDER BY Season;
/#


/* 17. Sorting with Multiple Columns:
- Retrieve all drivers sorted first by `Nationality` and then by `GivenName`.
*/
SELECT *
FROM sql_exercise1.drivers
ORDER BY Nationality, GivenName;
#/


/* 18. Descending Order:
- Retrieve all results sorted by `Points` in descending order.
*/
SELECT *
FROM sql_exercise1.results
ORDER BY Points DESC;
#/


/* 19. Sorting with NULLs:
- Retrieve all drivers and sort by `DateOfBirth`, placing NULL values last.
*/
SELECT *
FROM sql_exercise1.drivers
ORDER BY 
	DateOfBirth IS NULL ASC,
    DateOfBirth;



/* 20. Top N Results:
- Retrieve the top 5 drivers with the highest `Points` in the 2020 season.
*/ 
SELECT *
FROM sql_exercise1.results # driver_standings
WHERE Season = 2020
ORDER BY Points DESC
LIMIT 5;



/*21. Basic LIMIT:
- Retrieve the first 10 constructors from the `constructors` table.
*/
SELECT *
FROM sql_exercise1.constructors
LIMIT 10;
#/


/* 22. LIMIT with OFFSET:
- Retrieve 10 drivers starting from the 11th driver in the list.
*/
SELECT *
FROM sql_exercise1.drivers
LIMIT 10 OFFSET 10;
#/


/* 23. Top N Results with OFFSET:
- Retrieve the next 10 drivers after the top 5 drivers with the most `Points` in the 2021 season.
*/
SELECT *
FROM sql_exercise1.results
WHERE Season = 2021
ORDER BY Points DESC
LIMIT 10 OFFSET 5;
#/


/* 24. LIMIT without ORDER BY:
- Retrieve the first 5 results of the 2020 season without specifying the order.
*/
SELECT *
FROM sql_exercise1.results
WHERE Season = 2020
LIMIT 5;
#/


/* 25. Pagination:
- Retrieve drivers for the 2020 season, showing results 11 through 20.
*/
SELECT *
FROM sql_exercise1.results
WHERE Season = 2020 #ORDER BY Points
LIMIT 10 OFFSET 10;



/* 26. SUM Function:
- Calculate the total `Points` scored in the 2024 season.
*/
SELECT COUNT(Points) AS TotalPoints
FROM sql_exercise1.results
WHERE Season = 2024;
#/


/* 27. AVG Function:
- Calculate the average `Points` scored by drivers in the 2000 season.
*/
SELECT AVG(Points) AS Avg_points
FROM sql_exercise1.results
WHERE Season = 2000;
#/


/* 28. MAX and MIN Functions:
- Find the maximum and minimum `Points` scored by a driver in the 2021 season.
*/
SELECT MAX(Points) AS MaxPoints, MIN(Points) AS MinPoints
FROM sql_exercise1.results
WHERE Season = 2021;
#/


/* 29. COUNT Function:
- Count the number of races in the 2000 season.
*/
SELECT COUNT(DISTINCT(Round)) AS Total_races
FROM sql_exercise1.results
WHERE Season = 2000;
#/


/* 30. GROUP_CONCAT Function:
- List all drivers in each constructor, concatenated into a single column.
*/
SELECT DISTINCT(CONCAT(GivenName, " ", FamilyName, ",", ConstructorName)) AS Name_Constructor, ConstructorName
FROM sql_exercise1.results
ORDER BY ConstructorName;
# My attempt

SELECT ConstructorName,
	GROUP_CONCAT(
    DISTINCT(CONCAT(" ", GivenName, " ", FamilyName)) ORDER BY FamilyName
    ) AS Drivers
FROM results
GROUP BY ConstructorName;
# The answer 


/* 31. Basic GROUP BY:
- Retrieve the total `Points` scored by each constructor in the 2000 season.
*/
SELECT ConstructorName, SUM(Points) AS TotalPoints
FROM sql_exercise1.results
WHERE Season = 2000
GROUP BY ConstructorName
ORDER BY TotalPoints DESC;
#/



/* 32. GROUP BY with HAVING:
- Retrieve constructors that have more than 20 `Points` in the 2002 season.
*/
SELECT ConstructorName, SUM(Points) AS Total_points
FROM sql_exercise1.results
WHERE Season = 2002
GROUP BY ConstructorName
HAVING Total_points > 20;
#/



/* 33. COUNT with GROUP BY:
- Count the number of races each constructor participated in during 2020.
*/
SELECT ConstructorName, COUNT(*) AS NumOfRaces
FROM sql_exercise1.results
WHERE Season = 2020
GROUP BY ConstructorName;
#/


/* 34. SUM with GROUP BY:
- Calculate the total `Points` for each driver, grouped by `Nationality`.
*/
SELECT Nationality, SUM(Points) TotalPoints
FROM sql_exercise1.results
GROUP BY Nationality
ORDER BY TotalPoints DESC;
-- I like my answer better


/* 35. GROUP BY with Multiple Columns:
- Retrieve the average `Points` for each constructor and season combination.
*/
SELECT Season, ConstructorName, AVG(Points) avg_points
FROM sql_exercise1.results
GROUP BY Season, ConstructorName
ORDER BY avg_points DESC;
#/


/* 36. Inner Join:
- Retrieve driver names and their corresponding constructor names for races in the 2000 season.
*/
SELECT GivenName, FamilyName, ConstructorName
FROM sql_exercise1.results
WHERE Season = 2000
GROUP BY GivenName, FamilyName, ConstructorName;
-- why dough



/* 37. Left Join:
- Retrieve all constructors and any drivers who raced for theM(include constructors with no drivers).
*/
SELECT resh.ConstructorName, resh.DriverID, driv.GivenName, driv.FamilyName
FROM sql_exercise1.results_history AS resh
LEFT JOIN sql_exercise1.drivers AS driv
	ON resh.DriverID = driv.driverId
GROUP BY resh.ConstructorName, resh.DriverID, driv.GivenName, driv.FamilyName;

SELECT c.constructorId, d.GivenName, d.FamilyName
FROM constructors c
LEFT JOIN results r ON c.constructorId = r.ConstructorName 
LEFT JOIN drivers d ON r.DriverID = d.DriverID
GROUP BY c.constructorId, d.GivenName, d.FamilyName;
-- ok

/* 38. Right Join:
- Retrieve all results and the corresponding drivers for each result, including results with no drivers.
*/
SELECT res.Season, res.Round, res.GivenName, resh.DriverName
FROM sql_exercise1.results AS res
JOIN sql_exercise1.results_history AS resh
	ON res.Season = resh.Season
		AND res.Round = resh.Round;

-- meh
SELECT r.Season, r.Round, r.CircuitID, d.GivenName, d.FamilyName
FROM results r
RIGHT JOIN drivers d ON r.DriverID = d.DriverID;
--


/* 39. Left Join:
- Retrieve a list of all drivers and their corresponding results, including drivers who have not participated in any races.
*/
SELECT DISTINCT(dr.FamilyName), dr.GivenName, r.Season, r.CircuitID, resh.Season, resh.CircuitID, resq.Season, resq.CircuitID
FROM sql_exercise1.drivers AS dr
LEFT JOIN results AS r
	ON dr.driverId = r.DriverID
LEFT JOIN results_history AS resh
	ON r.DriverID = resh.DriverID
LEFT JOIN results_qualy AS resq
	ON resh.DriverID = resq.DriverID
;




/* 40. Join with Multiple Tables:
- Retrieve the GivenName, FamilyName, and ConstructorName for each driver, along with their total Points earned in the 2000 season.
*/
SELECT GivenName, FamilyName, ConstructorName, SUM(Points) AS TotalPoints
FROM sql_exercise1.results
WHERE Season = 2000
GROUP BY GivenName, FamilyName, ConstructorName
ORDER BY TotalPoints DESC;



/* 41. Simple Subquery:
- Retrieve drivers who have more points than the driver with the least points in the 2000 season.
*/
SELECT GivenName, FamilyName, SUM(Points) AS TotalPoints
FROM sql_exercise1.results
WHERE Season = 2000
GROUP BY GivenName, FamilyName
HAVING SUM(Points) > (SELECT AVG(Points) 
					 FROM sql_exercise1.results)
;



/* 42. Subquery in SELECT:
- Retrieve the `GivenName` and `FamilyName` of drivers along with their highest `Points` in any race.
*/
SELECT GivenName, FamilyName, MAX(Points) AS Max_Points
FROM sql_exercise1.results
GROUP BY GivenName, FamilyName;



/* 43. Correlated Subquery:
- Retrieve constructors and their drivers where the driver’s `Points` is greater than the average `Points` for that constructor.
*/
SELECT GivenName, FamilyName, ConstructorName, Points
FROM sql_exercise1.results AS res
WHERE  (SELECT GivenName, Points FROM sql_exercise1.results GROUP BY GivenName) > (SELECT ConstructorName, AVG(Points) FROM sql_exercise1.results GROUP BY ConstructorName);

SELECT GivenName, FamilyName, ConstructorName, Points
FROM sql_exercise1.results AS res
WHERE Points > (
    SELECT AVG(r2.Points)
    FROM sql_exercise1.results AS r2
    WHERE r2.ConstructorName = res.ConstructorName
);



/*44. Simple CTE
- Retrieve the average points scored per driver in the 2000 season. 
Use a CTE to first calculate the total points scored by each driver, 
and then calculate the average from this aggregated data.
*/
WITH cte1 AS
( 
SELECT Season, GivenName, FamilyName, SUM(Points) AS TotalPoints
FROM sql_exercise1.results
GROUP BY GivenName, FamilyName, Season
)
SELECT GivenName, FamilyName, AVG(TotalPoints) AS avg_points
FROM cte1
WHERE Season = 2000
GROUP BY GivenName, FamilyName;



/* 45. Complex CTE
- Retrieve drivers who have finished in the top 3 positions in more than 5 races in the 2000 season, along with their average points per race.
*/

WITH cte2 AS 
(SELECT Season, Round, GivenName, FamilyName, Points, Position
FROM sql_exercise1.results
WHERE Position IN (1, 2, 3) AND Season = 2000
)

/*
If a drivers comes 1st - 10 points, if they come 2nd -  6 points
if they come 3rd - 4.
If a driver finished 3rd a minimum of 5 times, then they would have at least 20. 
Any driver less than 20 points didn't attain the top three positions at least 5 times.
*/

SELECT GivenName, FamilyName, AVG(Points) AS avg_points, SUM(Points) AS totPoints
FROM cte2
GROUP BY GivenName, FamilyName
HAVING totPoints > 20
;





WITH top3Races AS (
    SELECT 
        r.DriverID, 
        COUNT(*) AS Top3Count
    FROM 
        results r
    WHERE 
        r.Season = 2000 AND r.Position <= 3
    GROUP BY 
        r.DriverID
    HAVING 
        COUNT(*) > 5
),
DriverPoints AS (
    SELECT 
        d.DriverID, 
        d.GivenName, 
        d.FamilyName, 
        AVG(r.Points) AS AvgPointsPerRace
    FROM 
        drivers d
    JOIN 
        results r ON d.DriverID = r.DriverID
    WHERE 
        r.Season = 2000
    GROUP BY 
        d.DriverID, d.GivenName, d.FamilyName
)
SELECT 
    t.GivenName, 
    t.FamilyName, 
    t.AvgPointsPerRace
FROM 
    Top3Races tr
JOIN 
    DriverPoints t ON tr.DriverID = t.DriverID;

















