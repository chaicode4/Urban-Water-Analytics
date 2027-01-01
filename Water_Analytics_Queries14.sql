SELECT 'Water_Production' AS Table_Name, COUNT(*) AS Total_Rows FROM Water_Production
UNION ALL
SELECT 'Zone_Details', COUNT(*) FROM Zone_Details
UNION ALL
SELECT 'Water_Distribution', COUNT(*) FROM Water_Distribution
UNION ALL
SELECT 'Consumer_Readings', COUNT(*) FROM Consumer_Readings
UNION ALL
SELECT 'Complaints', COUNT(*) FROM Complaints;