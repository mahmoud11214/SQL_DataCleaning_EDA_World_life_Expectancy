#   World Lif Expectancy Project  (Data Cleaning) phase

SELECT *
FROM world_life_expectancy
;

# 1st we try to discover and remove any duplicates
SELECT Country, Year, CONCAT(Country, Year), COUNT(CONCAT(Country, Year))
FROM world_life_expectancy
GROUP BY Country, Year, CONCAT(Country, Year)
HAVING COUNT(CONCAT(Country, Year)) > 1
;

# This Query it to find the Row_ID of the Duplicates
SELECT *
FROM (
	SELECT Row_ID,
	CONCAT(Country, Year),
	ROW_NUMBER() OVER(PARTITION BY CONCAT(Country, Year) ORDER BY CONCAT(Country, Year)) AS Row_Num
	FROM world_life_expectancy ) AS Row_Table
WHERE Row_Num > 1
;
# This Query it to Remove the Duplicates
DELETE FROM world_life_expectancy
WHERE Row_ID IN ( 
				SELECT Row_ID
				FROM (
						SELECT Row_ID,
						CONCAT(Country, Year),
						ROW_NUMBER() OVER(PARTITION BY CONCAT(Country, Year) ORDER BY CONCAT(Country, Year)) AS Row_Num
						FROM world_life_expectancy ) AS Row_Table
						WHERE Row_Num > 1
)
;



# Now we will try to deal with the blank data in the Status Column , so in this data set we can fill the empty ones based on the data we have 
SELECT *
FROM world_life_expectancy
WHERE Status = ''
;

SELECT DISTINCT (Status)
FROM world_life_expectancy
WHERE Status <> ''
;

SELECT DISTINCT(Country)
FROM world_life_expectancy
WHERE Status = 'Developing'
;


UPDATE world_life_expectancy # this query did't work , u can see the error
SET Status = 'Developing'
WHERE Country IN (
					SELECT DISTINCT(Country)
					FROM world_life_expectancy
					WHERE Status = 'Developing'
                    )
;

# then we will try another solution
UPDATE world_life_expectancy t1
JOIN world_life_expectancy t2
	ON  t1.Country = t2.Country
SET t1.Status = 'Developing'
WHERE t1.Status = ''
AND t2.Status <> ''
AND t2.Status = 'Developing'
;


SELECT *
FROM world_life_expectancy
WHERE Country = 'United States of America'
;

UPDATE world_life_expectancy t1
JOIN world_life_expectancy t2
	ON  t1.Country = t2.Country
SET t1.Status = 'Developed'
WHERE t1.Status = ''
AND t2.Status <> ''
AND t2.Status = 'Developed'
;

# End of the Status Column

# Start of the Life expectancy Col

SELECT *
FROM world_life_expectancy
;

SELECT *
FROM world_life_expectancy
WHERE `Life expectancy` = ''
;

# here we will try to fill the gaps of the Life expectancy col with the AVG of the previuos year and the Following Year

SELECT *
FROM world_life_expectancy
#WHERE `Life expectancy` = ''
;

# here we will join the table on itself (SELF JOIN on the country and the Year)
SELECT t1.Country, t1.Year, t1.`Life expectancy`,
t2.Country, t2.Year, t2.`Life expectancy`,
t3.Country, t3.Year, t3.`Life expectancy`,
ROUND((t2.`Life expectancy` + t3.`Life expectancy`)/2, 1)# Round the OUTPUT to 1 Decimal point
FROM world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
    AND t1.Year = t2.Year - 1
JOIN world_life_expectancy t3
	ON t1.Country = t3.Country
    AND t1.Year = t3.Year + 1
WHERE t1.`Life expectancy` = ''
;


# now we will take the value of that average and Populate it 
UPDATE world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
    AND t1.Year = t2.Year - 1
JOIN world_life_expectancy t3
	ON t1.Country = t3.Country
    AND t1.Year = t3.Year + 1
SET t1.`Life expectancy` = ROUND((t2.`Life expectancy` + t3.`Life expectancy`)/2, 1)
WHERE  t1.`Life expectancy` = ''
;


SELECT *
FROM world_life_expectancy
#WHERE `Life expectancy` = ''
;
# END OF THE DATA CLEANING PHASE

