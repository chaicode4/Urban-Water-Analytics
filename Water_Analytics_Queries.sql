
USE Urban_Water_Analytics;

-- 1. Total Water Production
SELECT SUM(Water_Produced_Litres) AS Total_Production
FROM Water_Production;

-- 2. Total Water Supply
SELECT SUM(Water_Supplied_Litres) AS Total_Supply
FROM Water_Distribution;

-- 3. Total Consumption
SELECT SUM(Consumption_Litres) AS Total_Consumption
FROM Consumer_Readings;

-- 4. Distribution Gap
SELECT
SUM(Water_Supplied_Litres) - 
(SELECT SUM(Consumption_Litres) FROM Consumer_Readings)
AS Distribution_Gap
FROM Water_Distribution;

-- 5. Complaints by Status
SELECT Status, COUNT(*) AS Complaint_Count
FROM Complaints
GROUP BY Status;

-- 6. Complaints by Type
SELECT Complaint_Type, COUNT(*) AS Total
FROM Complaints
GROUP BY Complaint_Type;

-- 7. Zone-wise Water Supply
SELECT Zone_ID, SUM(Water_Supplied_Litres) AS Total_Supply
FROM Water_Distribution
GROUP BY Zone_ID;

-- 8. Zone-wise Consumption
SELECT Zone_ID, SUM(Consumption_Litres) AS Total_Consumption
FROM Consumer_Readings
GROUP BY Zone_ID;

-- 9. Plant-wise Production
SELECT Plant_ID, SUM(Water_Produced_Litres) AS Total_Production
FROM Water_Production
GROUP BY Plant_ID;
