SELECT (SELECT SUM(Water_Supplied_Litres) FROM Water_Distribution) - (SELECT SUM(Consumption_Litres) FROM Consumer_Readings) AS Distribution_Gap;

SELECT COUNT(*) AS Total_Complaints
FROM Complaints;

SELECT Status, COUNT(*) AS Total
FROM Complaints
GROUP BY Status;

SELECT Complaint_Type, COUNT(*) AS Total
FROM Complaints
GROUP BY Complaint_Type
ORDER BY Total DESC;

SELECT 
    Zone_ID,
    SUM(Water_Supplied_Litres) AS Total_Supply
FROM Water_Distribution
GROUP BY Zone_ID
ORDER BY Total_Supply DESC;



SELECT
    Zone_ID,
    SUM(Consumption_Litres) AS Total_Consumption
FROM Consumer_Readings
GROUP BY Zone_ID
ORDER BY Total_Consumption DESC;


SELECT
    w.Zone_ID,
    SUM(w.Water_Supplied_Litres) AS Total_Supply,
    SUM(c.Consumption_Litres) AS Total_Consumption,
    SUM(w.Water_Supplied_Litres) - SUM(c.Consumption_Litres) AS Distribution_Gap
FROM Water_Distribution w
JOIN Consumer_Readings c
    ON w.Zone_ID = c.Zone_ID
    AND w.Date = c.Date
GROUP BY w.Zone_ID;


SELECT
    Zone_ID,
    COUNT(*) AS Total_Complaints
FROM Complaints
GROUP BY Zone_ID
ORDER BY Total_Complaints DESC;

SELECT
    Plant_ID,
    SUM(Water_Produced_Litres) AS Total_Production
FROM Water_Production
GROUP BY Plant_ID
ORDER BY Total_Production DESC;