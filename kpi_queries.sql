-- Total Orders
SELECT COUNT(*) AS Total_Orders
FROM fact_swiggy_orders;

-- Average Rating
SELECT AVG(Rating) AS Avg_Rating
FROM fact_swiggy_orders;

-- Average Price
SELECT AVG(Price_INR) AS Avg_Price
FROM fact_swiggy_orders;

-- Top Restaurants by Rating
SELECT 
r.Restaurant_Name,
AVG(f.Rating) AS Avg_Rating
FROM fact_swiggy_orders f
JOIN dim_restaurant r
ON f.restaurant_id = r.restaurant_id
GROUP BY r.Restaurant_Name
ORDER BY Avg_Rating DESC;