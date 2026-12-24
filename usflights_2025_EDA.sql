CREATE TABLE USFLIGHTS_2025 (
	YEAR SMALLINT NULL,
	QUARTER SMALLINT NULL,
	MONTH SMALLINT NULL,
	DAYOFMONTH SMALLINT NULL,
	DAYOFWEEK SMALLINT NULL,
	FLIGHTDATE DATE NULL,
	REPORTING_AIRLINE VARCHAR(5) NULL,
	FLIGHT_NUMBER_REPORTING_AIRLINE VARCHAR(20) NULL,
	ORIGIN VARCHAR(50) NULL,
	ORIGINCITYNAME VARCHAR(50) NULL,
	ORIGINSTATE VARCHAR(50) NULL,
	DEST VARCHAR(50) NULL,
	DESTCITYNAME VARCHAR(50) NULL,
	DESTSTATE VARCHAR(50) NULL,
	CRSDEPTIME INT NULL,
	DEPTIME INT NULL,
	DEPDELAY INT NULL,
	DEPDELAYMINUTES INT NULL,
	DEPDEL15 INT NULL,
	TAXIOUT INT NULL,
	WHEELSOFF INT NULL,
	WHEELSON INT NULL,
	TAXIIN INT NULL,
	CRSARRTIME INT NULL,
	ARRTIME INT NULL,
	ARRDELAY INT NULL,
	ARRDELAYMINUTES INT NULL,
	ARRDEL15 INT NULL,
	CANCELLED smallint NULL,
	CANCELLATIONCODE VARCHAR(20) NULL,
	DIVERTED INT NULL,
	CRSELAPSEDTIME INT NULL,
	ACTUALELAPSEDTIME INT NULL,
	AIRTIME INT NULL,
	DISTANCE INT NULL,
	CARRIERDELAY INT NULL,
	WEATHERDELAY INT NULL,
	NASDELAY INT NULL,
	SECURITYDELAY INT NULL,
	LATEAIRCRAFTDELAY INT NULL
);

SELECT * FROM USFLIGHTS_2025 LIMIT 50;

-- EDA TO UNDERSTAND DATA--

SELECT 
	count(*) as total_rows,
	min(FLIGHTDATE) as min_date,
	max(FLIGHTDATE) as max_date,
	sum(case when cancelled =1 then 1 else 0 end) as cancelled_flights
from USFLIGHTS_2025;

-- TO CHECK IF CANCELLED FLIGHTS ARE COUNTING CORRECT-- 

select * 
from USFLIGHTS_2025 
where cancelled is not null and cancelled !=0;

--TO CHECK IF FLIGHT DIVERTED

SELECT diverted, COUNT(*) as flight_count
FROM USFLIGHTS_2025
GROUP BY diverted;			

-- TO CHECK ROUTES WITH THEIR CITIES (All routes in this data)

SELECT DISTINCT origin,
				origincityname,
				dest,
				destcityname
FROM USFLIGHTS_2025;			

--TO CHECK unique AIRPORTS (All US unique airports)

SELECT origin AS airport FROM usflights_2025
UNION
SELECT dest AS airport FROM usflights_2025;

--TO CHECK ALL AIRLINES (all unique airlines)

SELECT DISTINCT reporting_airline
FROM USFLIGHTS_2025;

--1)--DUPLICATE CHECK--
--(checking if same flight detail is cancelled and diverted both , and if flight date and airline code are missing,
-- if a flight is not cancelled and not diverted also in arrival delay null)
SELECT 
	COUNT(*) FILTER( WHERE cancelled =1 and diverted =1 ) as both_flag,
	COUNT(*) FILTER( WHERE flightdate is null OR reporting_airline is null ) as missing_value,
	COUNT(*) FILTER( WHERE cancelled =0 and diverted =0 and arrdelay is null) as completed_missing_arrdelay
FROM USFLIGHTS_2025;	

--2)--Cancellation breakdown--
--(By total_flight cancelled with their reason)

SELECT COALESCE (cancellationcode, 'NONE/BLANK') as Code,
	CASE cancellationcode
		WHEN 'A' THEN 'carrier'
		WHEN 'B' THEN 'weather'
		WHEN 'C' THEN 'NAS'
		WHEN 'D' THEN 'Security'
		ELSE 'NOT CANCELLED'
	END AS cancellation_reason,
	count(*) as no_of_flights
FROM USFLIGHTS_2025
WHERE cancelled =1
GROUP BY code, cancellation_reason
ORDER BY no_of_flights DESC;


-- 3) DELAY CAUSE COMPLETENESS
-- Checking how many flights delayed >15 mins are missing all delay cause columns

SELECT 
	COUNT(*) FILTER( WHERE arrdel15 =1) as delayed_morethan_15minutes,
	COUNT(*) FILTER( 
		WHERE arrdel15 =1
			AND carrierdelay is null
			AND weatherdelay is null
			AND nasdelay is null
			AND securitydelay is null
			AND lateaircraftdelay is null
		) as delay_cause_missing
FROM USFLIGHTS_2025;		
	
--4)--Airline & route sanity (business lens)
-- 4.1). Airline-level reliability check

SELECT reporting_airline,
	COUNT(*) AS total_flights,
	SUM(case when cancelled =1 then 1 else 0 end) as cancelled_flights,
	round(avg(cancelled)*100,2) as avg_cancellation_percentage,
	round(avg(diverted)*100,2) as avg_divert_percentage,
	round(avg(arrdelay) filter(where cancelled =0 and diverted =0),1) as avg_arr_delay_min
FROM USFLIGHTS_2025
GROUP BY reporting_airline
ORDER by total_flights DESC;


-- 4.2) Top 10 busiest routes (volume + delay)

SELECT
	origin,dest,
	count(*) as total_flights,
	round(avg(cancelled)*100,2) as avg_cancellation_percentage,
	round(avg(arrdelay) filter(where cancelled = 0 and diverted =0),1) as avg_arr_delay_min
FROM USFLIGHTS_2025	
GROUP BY origin, dest
ORDER by total_flights DESC
limit 10;

--4.3) Outliers / extreme values check

SELECT
    MIN(depdelay) AS min_dep_delay,
    MAX(depdelay) AS max_dep_delay,
    MIN(arrdelay) AS min_arr_delay,
    MAX(arrdelay) AS max_arr_delay
FROM usflights_2025
WHERE cancelled = 0 AND diverted = 0;





