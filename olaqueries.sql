DROP TABLE IF EXISTS bookings;
CREATE TABLE bookings (
    Booking_Date DATETIME,
    Booking_Time TIME,
    Booking_ID VARCHAR(20) PRIMARY KEY,
    Booking_Status VARCHAR(30),
    Customer_ID VARCHAR(20),
    Vehicle_Type VARCHAR(30),
    Pickup_Location VARCHAR(50),
    Drop_Location VARCHAR(50),
    V_TAT INT NULL,
    C_TAT INT NULL,
    Canceled_Rides_by_Customer VARCHAR(255) NULL,
    Canceled_Rides_by_Driver VARCHAR(255) NULL,
    Incomplete_Rides VARCHAR(5) NULL,
    Incomplete_Rides_Reason VARCHAR(255) NULL,
    Booking_Value DECIMAL(10,2) NULL,
    Payment_Method VARCHAR(30) NULL,
    Ride_Distance DECIMAL(6,2) NULL,
    Driver_Ratings DECIMAL(3,1) NULL,
    Customer_Rating DECIMAL(3,1) NULL,
    Vehicle_Images VARCHAR(255) NULL
);
SET sql_mode = '';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Bookings.csv'
INTO TABLE bookings
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Booking_Date, Booking_Time, Booking_ID, Booking_Status, Customer_ID, Vehicle_Type,
 Pickup_Location, Drop_Location, @V_TAT, @C_TAT, @Canceled_Rides_by_Customer,
 @Canceled_Rides_by_Driver, @Incomplete_Rides, @Incomplete_Rides_Reason, Booking_Value,
 @Payment_Method, @Ride_Distance, @Driver_Ratings, @Customer_Rating, Vehicle_Images)
SET
 V_TAT = NULLIF(@V_TAT, 'null'),
 C_TAT = NULLIF(@C_TAT, 'null'),
 Canceled_Rides_by_Customer = NULLIF(@Canceled_Rides_by_Customer, 'null'),
 Canceled_Rides_by_Driver = NULLIF(@Canceled_Rides_by_Driver, 'null'),
 Incomplete_Rides = NULLIF(@Incomplete_Rides, 'null'),
 Incomplete_Rides_Reason = NULLIF(@Incomplete_Rides_Reason, 'null'),
 Payment_Method = NULLIF(@Payment_Method, 'null'),
 Ride_Distance = NULLIF(@Ride_Distance, 'null'),
 Driver_Ratings = NULLIF(@Driver_Ratings, 'null'),
 Customer_Rating = NULLIF(@Customer_Rating, 'null');
 
 SELECT COUNT(*) FROM bookings;
 #1. Retrieve all successful bookings:
 describe bookings;
 select * from bookings where booking_status='success';
 
#2. Find the average ride distance for each vehicle type:
select distinct vehicle_type, avg(ride_distance) from bookings group by vehicle_type;
#3. Get the total number of cancelled rides by customers:
select * from bookings;
select count(canceled_rides_by_customer) as rides_canceled_by_customers from bookings;
#4. List the top 5 customers who booked the highest number of rides:
select * from bookings;
select customer_id, count(booking_id) as total_rides from bookings group by customer_id order by total_rides desc limit 5;

#5. Get the number of rides cancelled by drivers due to personal and car-related issues:
select * from bookings;
select count(canceled_rides_by_driver) from bookings where canceled_rides_by_driver='Personal & Car related issue';
#6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
select * from bookings;
select max(driver_ratings) as driver_max_rating, min(driver_ratings) as driver_min_rating from bookings where vehicle_type='Prime Sedan';

#7. Retrieve all rides where payment was made using UPI:
select * from bookings ;
select * from bookings where payment_method='upi';
#8. Find the average customer rating per vehicle type:
select distinct Vehicle_Type, avg(customer_rating) group by Vehicle_Type;
select * from bookings;
select vehicle_type, avg(customer_rating) from bookings group by vehicle_type;

#9. Calculate the total booking value of rides completed successfully:
select * from bookings;
select sum(booking_value) from bookings where booking_status='success';

#10. List all incomplete rides along with the reason:
select * from bookings;
select * from bookings where incomplete_rides<>'No';

