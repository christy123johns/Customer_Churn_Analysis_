SELECT
    Gender,
    COUNT(Gender) AS TotalCount,
    COUNT(Gender) * 100.0 / (SELECT COUNT(*) FROM db_churn.dbo.Customer_Data) AS Percentage
FROM db_churn.dbo.Customer_Data
GROUP BY Gender;


SELECT 
    Contract, 
    COUNT(*) AS TotalCount,
    COUNT(*) * 1.0 / SUM(COUNT(*)) OVER () AS Percentage
FROM db_churn.dbo.Customer_Data
GROUP BY Contract;

SELECT 
    Customer_Status, 
    COUNT(Customer_Status) AS TotalCount, 
    SUM(Total_Revenue) AS TotalRev,
    SUM(Total_Revenue) / (SELECT SUM(Total_Revenue) FROM db_churn.dbo.Customer_Data) * 100 AS RevPercentage
FROM db_churn.dbo.Customer_Data
GROUP BY Customer_Status;

SELECT 
    State, 
    COUNT(*) AS TotalCount,
    COUNT(*) * 100.0 / (SELECT COUNT(*) FROM db_churn.dbo.Customer_Data) AS Percentage
FROM db_churn.dbo.Customer_Data
GROUP BY State
ORDER BY Percentage DESC;

-- To get unique values 
SELECT Distinct Internet_Type
From db_churn.dbo.Customer_Data



