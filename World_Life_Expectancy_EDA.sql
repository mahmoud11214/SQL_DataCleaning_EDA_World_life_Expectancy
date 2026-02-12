# World Life Expectancy Project (Exploratory Data Analysis EDA)
# It is Where u start to trying to find insights and trends in the data that u can use then in the future

SELECT *
FROM world_life_expectancy
;

# we will try to find what each country has done in the past 15 years (2007-2022) with their life expectancy

SELECT Country, 
MIN(`Life expectancy`),
MAX(`Life expectancy`),
ROUND(MAX(`Life expectancy`) - MIN(`Life expectancy`),1) AS Life_Increase_15_Years
FROM world_life_expectancy
GROUP BY Country 
HAVING MIN(`Life expectancy`) <> 0 # because there is some coutries that has 0 values in that col so we neet to exclude them and clean them later
AND MAX(`Life expectancy`) <> 0
ORDER BY Life_Increase_15_Years ASC
;


SELECT Year, ROUND(AVG(`Life expectancy`),2) # this is for the whole world in each year
FROM world_life_expectancy
WHERE `Life expectancy` <> 0 # because there is some coutries that has 0 values so we neet to exclude them and clean them later
AND `Life expectancy` <> 0
GROUP BY Year
ORDER BY Year
;


# Here we also try to find the correlation between the columns Like Life Expectancy and GDP of these countries
# later we can run this query on Tablue or Power Pi to visualise it much easier
SELECT Country, ROUND(AVG(`Life expectancy`),1) AS Life_Exp, ROUND(AVG(GDP),1) AS GDP
FROM world_life_expectancy
GROUP BY Country
HAVING Life_Exp <> 0
AND GDP <> 0
ORDER BY  GDP DESC
; 

# this query is to find the correlation between the High GDP and Life Expectancy and also between the Low GDP and Life Expectancy
SELECT 
SUM(CASE WHEN GDP > 1500 THEN 1 ELSE 0 END) AS High_GDP_Count,
ROUND(AVG(CASE WHEN GDP > 1500 THEN `Life expectancy` ELSE NULL END),2) AS High_GDP_Life_expectancy,
SUM(CASE WHEN GDP < 1500 THEN 1 ELSE 0 END) AS Low_GDP_Count,
ROUND(AVG(CASE WHEN GDP < 1500 THEN `Life expectancy` ELSE NULL END),2) AS Low_GDP_Life_expectancy
FROM world_life_expectancy
; 




# here we will see the Average life Expectancy between the the Statuses

SELECT Status, ROUND(AVG(`Life expectancy`),1)
FROM world_life_expectancy
GROUP BY Status
;


SELECT Status, COUNT(DISTINCT Country), ROUND(AVG(`Life expectancy`),1)
FROM world_life_expectancy
GROUP BY Status;

SELECT Country, ROUND(AVG(`Life expectancy`),1) AS Life_Exp, ROUND(AVG(BMI),1) AS BMI
FROM world_life_expectancy
GROUP BY Country
HAVING Life_Exp <> 0
AND BMI <> 0
ORDER BY  BMI ASC
; 



# New Window Function Rolling by and it is written like this----> SUM(`Adult Mortality`) OVER(PARTITION BY Country ORDER BY Year )

SELECT Country,
Year,
`Life expectancy`,
`Adult Mortality`,
SUM(`Adult Mortality`) OVER(PARTITION BY Country ORDER BY Year ) AS Rolling_Total
FROM world_life_expectancy
WHERE Country LIKE '%United%'
;

# u can go further and see more correlations and insights as much as u want 

# End of Project 1