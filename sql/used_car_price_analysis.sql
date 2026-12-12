CREATE DATABASE used_car_analysis;

USE used_car_analysis;

select *
from used_car_listings;

-- Q1. How many cars are available in dataset?
SELECT COUNT(*) AS total_cars
FROM used_car_listings;

-- Q2. How many unique manufacturers are present?

SELECT COUNT(DISTINCT company) AS unique_manufacturers
FROM used_car_listings;

-- Q3. What are the minimum, maximum and average car prices?
SELECT
    MIN(Price) AS minimum_price,
    MAX(Price) AS maximum_price,
    ROUND(AVG(Price), 2) AS average_price
FROM used_car_listings;

-- Q4. Which manufacturers have the highest number of listings?
SELECT
    company,
    COUNT(*) AS total_cars
FROM used_car_listings
GROUP BY company
ORDER BY total_cars DESC;

-- Q5. Which manufacturers have the highest average car price?
SELECT company, AVG(PRICE) AS AVG_PRICE
FROM used_car_listings
group by company
order by AVG_PRICE DESC;

-- Q6. Which manufacturers have at least 10 car listings
-- and an average car price above ₹3,00,000?
SELECT
    company,
    COUNT(*) AS total_cars,
    ROUND(AVG(Price), 2) AS avg_price
FROM used_car_listings
GROUP BY company
HAVING COUNT(*) >= 10
   AND AVG(Price) > 300000
ORDER BY avg_price DESC;

-- Q7. Which fuel types have the highest average car price? Display the fuel type, 
-- total number of cars and average price. Show only fuel types with at least 20 listings. 
-- Sort by average price from highest to lowest.
SELECT FUEL_TYPE, AVG(PRICE) AS AVG_PRICE, COUNT(*) AS CAR_COUNT
FROM used_car_listings
GROUP BY FUEL_TYPE 
HAVING COUNT(*) >= 20
ORDER BY AVG_PRICE DESC;

-- Q8. Find the companies whose average car price is higher than the overall average car price across all listings.
-- Sort from highest to lowest average price.
WITH OVERALL_AVG AS (
SELECT AVG(PRICE) AS AVG_PRICE
FROM used_car_listings
)
SELECT COMPANY, AVG(PRICE) AS COMPANY_AVG_PRICE
FROM used_car_listings
GROUP BY COMPANY 
HAVING AVG(PRICE) > (
SELECT AVG_PRICE 
FROM OVERALL_AVG
)
ORDER BY COMPANY_AVG_PRICE DESC;

-- Q9. Find the top 5 most expensive cars in the dataset.
SELECT name, company, year, Price, fuel_type
FROM used_car_listings
ORDER BY Price DESC
LIMIT 5;

-- Q10. Analyse car listings by price category.
SELECT
    CASE
        WHEN Price < 300000 THEN 'Budget'
        WHEN Price <= 600000 THEN 'Mid-range'
        ELSE 'Premium'
    END AS price_category,
    COUNT(*) AS total_cars,
    ROUND(AVG(Price), 2) AS average_price,
    MAX(Price) AS highest_price
FROM used_car_listings
GROUP BY price_category
ORDER BY average_price DESC;

-- Business Insight:
-- Budget cars represent the largest segment with 373 listings.
-- Mid-range cars account for 245 listings, while Premium cars
-- have the smallest share with 106 listings.
-- This indicates that the dataset is concentrated in the
-- budget and mid-range used-car segments.
