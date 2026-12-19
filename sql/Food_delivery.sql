USE food_delivery_analysis;

TRUNCATE TABLE food_delivery;

SELECT COUNT(*) FROM food_delivery;

LOAD DATA LOCAL INFILE
'C:/Users/Rutuja/Downloads/Food Delivery Analytics/food_delivery_cleaned.csv'
INTO TABLE food_delivery
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM food_delivery;

DESCRIBE food_delivery;

SELECT *
FROM food_delivery
LIMIT 10;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Order_ID IS NULL) AS Missing_Order_ID,
    SUM(Order_Date IS NULL) AS Missing_Order_Date,
    SUM(Weather IS NULL) AS Missing_Weather,
    SUM(Vehicle_Type IS NULL) AS Missing_Vehicle_Type,
    SUM(Traffic_Level IS NULL) AS Missing_Traffic_Level,
    SUM(Time_taken_min IS NULL) AS Missing_Delivery_Time
FROM food_delivery;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Order_ID) AS Unique_Orders
FROM food_delivery;

SELECT
    MIN(Order_Date) AS First_Order_Date,
    MAX(Order_Date) AS Last_Order_Date
FROM food_delivery;

SELECT
    MIN(Time_taken_min) AS Minimum_Time,
    MAX(Time_taken_min) AS Maximum_Time,
    ROUND(AVG(Time_taken_min), 2) AS Average_Time,
    ROUND(AVG(Preparation_Time_Min), 2) AS Avg_Preparation_Time
FROM food_delivery;

SELECT
    Weather,
    COUNT(*) AS Total_Orders
FROM food_delivery
GROUP BY Weather
ORDER BY Total_Orders DESC;

SELECT
    Traffic_Level,
    COUNT(*) AS Total_Orders
FROM food_delivery
GROUP BY Traffic_Level
ORDER BY Total_Orders DESC;

SELECT
    Vehicle_Type,
    COUNT(*) AS Total_Orders
FROM food_delivery
GROUP BY Vehicle_Type
ORDER BY Total_Orders DESC;

SELECT
    Day_of_Week,
    COUNT(*) AS Total_Orders
FROM food_delivery
GROUP BY Day_of_Week
ORDER BY Total_Orders DESC;

SELECT
    Is_Weekend,
    COUNT(*) AS Total_Orders
FROM food_delivery
GROUP BY Is_Weekend;

SELECT
    Order_Hour,
    COUNT(*) AS Total_Orders
FROM food_delivery
GROUP BY Order_Hour
ORDER BY Total_Orders DESC;

SELECT
    Weather,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Weather
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Traffic_Level,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Traffic_Level
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Vehicle_Type,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Vehicle_Type
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Day_of_Week,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Day_of_Week
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Order_Hour,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Order_Hour
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Restaurant_Load,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Preparation_Time_Min), 2) AS Avg_Preparation_Time,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Restaurant_Load
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Delivery_Distance_Category,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Road_Distance_km), 2) AS Avg_Distance,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Delivery_Distance_Category
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Traffic_Level,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Average_Speed_kmph), 2) AS Avg_Speed
FROM food_delivery
GROUP BY Traffic_Level
ORDER BY Avg_Speed DESC;

SELECT
    Is_Weekend,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time,
    ROUND(AVG(Preparation_Time_Min), 2) AS Avg_Preparation_Time
FROM food_delivery
GROUP BY Is_Weekend;

SELECT
    Weather,
    Traffic_Level,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Weather, Traffic_Level
ORDER BY Avg_Delivery_Time DESC;

SELECT
    Restaurant_Load,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Preparation_Time_Min), 2) AS Avg_Preparation_Time,
    ROUND(AVG(Time_taken_min - Preparation_Time_Min), 2) AS Avg_Post_Preparation_Time
FROM food_delivery
GROUP BY Restaurant_Load
ORDER BY Avg_Preparation_Time DESC;

SELECT
    Order_ID,
    Order_Date,
    Order_Hour,
    Weather,
    Traffic_Level,
    Vehicle_Type,
    Road_Distance_km,
    Time_taken_min
FROM food_delivery
ORDER BY Time_taken_min DESC
LIMIT 10;

SELECT
    Order_ID,
    Order_Date,
    Order_Hour,
    Weather,
    Traffic_Level,
    Vehicle_Type,
    Road_Distance_km,
    Time_taken_min
FROM food_delivery
ORDER BY Time_taken_min ASC
LIMIT 10;

SELECT
    CASE
        WHEN Time_taken_min < 30 THEN 'Fast'
        WHEN Time_taken_min BETWEEN 30 AND 45 THEN 'Moderate'
        ELSE 'Slow'
    END AS Delivery_Category,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY Delivery_Category
ORDER BY Total_Orders DESC;

SELECT
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery;

SELECT
    Traffic_Level,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Traffic_Level
ORDER BY Delay_Percentage DESC;

SELECT
    Weather,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Weather
ORDER BY Delay_Percentage DESC;

SELECT
    Vehicle_Type,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Vehicle_Type
ORDER BY Delay_Percentage DESC;

SELECT
    Restaurant_Load,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Restaurant_Load
ORDER BY Delay_Percentage DESC;

SELECT
    Delivery_Distance_Category,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Delivery_Distance_Category
ORDER BY Delay_Percentage DESC;

SELECT
    Day_of_Week,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Day_of_Week
ORDER BY Delay_Percentage DESC;

SELECT
    Order_Hour,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY Order_Hour
ORDER BY Delay_Percentage DESC;

SELECT
    Order_ID,
    Order_Date,
    Order_Hour,
    Weather,
    Traffic_Level,
    Vehicle_Type,
    Restaurant_Load,
    Road_Distance_km,
    Preparation_Time_Min,
    Time_taken_min
FROM food_delivery
ORDER BY Time_taken_min DESC
LIMIT 10;

SELECT
    Weather,
    Traffic_Level,
    Restaurant_Load,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY
    Weather,
    Traffic_Level,
    Restaurant_Load
HAVING COUNT(*) >= 50
ORDER BY Delay_Percentage DESC;

SELECT
    MONTH(Order_Date) AS Month_Number,
    MONTHNAME(Order_Date) AS Month_Name,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Time_taken_min), 2) AS Avg_Delivery_Time
FROM food_delivery
GROUP BY
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY Month_Number;

SELECT
    MONTH(Order_Date) AS Month_Number,
    MONTHNAME(Order_Date) AS Month_Name,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) AS Delayed_Orders,
    ROUND(
        SUM(CASE WHEN Time_taken_min > 45 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Delay_Percentage
FROM food_delivery
GROUP BY
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY Month_Number;

