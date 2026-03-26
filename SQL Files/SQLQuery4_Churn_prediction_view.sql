--  Create View for Power BI

CREATE VIEW vw_ChurnData AS
SELECT *
FROM dbo.Prod_Churn
WHERE Customer_Status IN ('Churned', 'Stayed');
GO

CREATE VIEW vw_JoinData AS
SELECT *
FROM dbo.Prod_Churn
WHERE Customer_Status = 'Joined';
GO

