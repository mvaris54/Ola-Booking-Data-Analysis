
DESCRIBE bookings;

-- 1. Retrieve all successful bookings
SELECT count(*)
FROM bookings
WHERE booking_status = 'Success';
-- 2. Find average ride distance for each vehicle type
SELECT vehicle_type,
       AVG(ride_distance) AS avg_ride_distance
FROM bookings
GROUP BY vehicle_type;

-- Success Rate per Vehicle Type


SELECT Vehicle_Type,
COUNT(CASE WHEN Booking_Status='Success' THEN 1 END) *100.0 / COUNT(*) AS Success_Rate
FROM bookings
GROUP BY Vehicle_Type;

-- Peak Booking Hour Analysis
SELECT HOUR(Time) AS Booking_Hour,
COUNT(*) AS Total_Rides
FROM bookings
GROUP BY Booking_Hour
ORDER BY Total_Rides DESC;

-- top 3 Busy Locations (Window Function)
SELECT *
FROM (
SELECT Pickup_Location,
COUNT(*) AS Total_Rides,
RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
FROM bookings
GROUP BY Pickup_Location
) t
WHERE rnk <=3;
-- . Total number of cancelled rides by customers
SELECT COUNT(*) AS Cancelled_By_Customers
FROM bookings
WHERE Canceled_Rides_by_Customer IS NOT NULL;
-- 4. Top 5 customers who booked highest rides
SELECT customer_id,
       COUNT(*) AS total_rides
FROM bookings
GROUP BY customer_id
ORDER BY total_rides DESC
LIMIT 5;
-- 5. Rides cancelled by drivers due to personal & car issues
SELECT COUNT(*) 
FROM bookings
WHERE Canceled_Rides_by_Driver 
LIKE '%Personal%';


-- 6. Max & Min driver ratings for Prime Sedan
SELECT 
MAX(Driver_Ratings) AS Max_Rating,
MIN(Driver_Ratings) AS Min_Rating
FROM bookings
WHERE Vehicle_Type = 'Prime Sedan';
-- 7. Retrieve all rides paid using UPI
SELECT *
FROM bookings
WHERE Payment_Method = 'UPI';
-- 8. Average customer rating per vehicle type
SELECT Vehicle_Type,
AVG(Customer_Rating) AS Avg_Customer_Rating
FROM bookings
GROUP BY Vehicle_Type;
-- 9. Total booking value of successful rides
SELECT SUM(Booking_Value) AS Total_Value
FROM bookings
WHERE Booking_Status = 'Success';
-- List incomplete rides with reason
SELECT Booking_ID,
Incomplete_Rides,
Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides = 'Yes';

-- Daily Revenue Trend
SELECT Date,
SUM(Booking_Value) AS Daily_Revenue
FROM bookings
WHERE Booking_Status='Success'
GROUP BY Date
ORDER BY Date;