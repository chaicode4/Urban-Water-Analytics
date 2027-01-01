SELECT SUM(Water_Produced_Litres) AS Total_Production
FROM Water_Production;

SELECT SUM(Water_Supplied_Litres) AS Total_Water_Supplied
FROM Water_Distribution;

SELECT SUM(Consumption_Litres) AS Total_Consumption
FROM Consumer_Readings;

SELECT 
    SUM(Water_Supplied_Litres) - 
    (SELECT SUM(Consumption_Litres) FROM Consumer_Readings)
    AS Distribution_Gap;
    
    SELECT
    (SELECT SUM(Water_Supplied_Litres)
     FROM Water_Distribution)
    -
    (SELECT SUM(Consumption_Litres)
     FROM Consumer_Readings)
    AS Distribution_Gap;