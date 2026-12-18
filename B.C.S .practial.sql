
CREATE DATABASE Churn_Analysis;

USE Churn_Analysis;

SHOW DATABASES;

USE Churn_Analysis;


CREATE TABLE IF NOT EXISTS CustomerSubscriptions (
    CustomerID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    SubscriptionType VARCHAR(20),
    SubscriptionDate DATE,
    LastLoginDate DATE,
    TotalSessions INT,
    FeedbackScore INT,
    IsChurned TINYINT
);

SHOW TABLES;

DESCRIBE CustomerSubscriptions;

select * from CustomerSubscriptions;


USE Churn_Analysis;

SELECT COUNT(*) AS Total_Customers FROM CustomerSubscriptions;

SELECT * FROM CustomerSubscriptions LIMIT 10;


USE Churn_Analysis;

SELECT
    SubscriptionType,

    SUM(CASE
        WHEN IsChurned = 0 THEN 1
        ELSE 0
    END) AS Active_Customers,

    SUM(CASE
        WHEN IsChurned = 1 THEN 1
        ELSE 0
    END) AS Churned_Customers,

    COUNT(*) AS Total_Customers

FROM CustomerSubscriptions

GROUP BY SubscriptionType;

USE Churn_Analysis;

SELECT
    SubscriptionType,
    SUM(CASE WHEN IsChurned = 0 THEN 1 ELSE 0 END) AS Active_Customers,
    SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    COUNT(*) AS Total_Customers
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

USE Churn_Analysis;

SELECT
    SubscriptionType,
    Gender,
    ROUND(AVG(FeedbackScore), 2) AS Average_Feedback
FROM CustomerSubscriptions
GROUP BY
    SubscriptionType,
    Gender
ORDER BY
    SubscriptionType,
    Gender;
    
    USE Churn_Analysis;

SELECT
    CustomerID,
    Name,
    TotalSessions,
    FeedbackScore
FROM CustomerSubscriptions
WHERE
    TotalSessions < 5
    AND FeedbackScore < 5;
    
USE Churn_Analysis;

SELECT
    CustomerID,
    Name,
    LastLoginDate,
    DATEDIFF(CURDATE(), LastLoginDate) AS Days_Since_Last_Login
FROM CustomerSubscriptions
WHERE LastLoginDate <= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
ORDER BY LastLoginDate ASC;

USE Churn_Analysis;

SELECT
    SubscriptionType,

    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN IsChurned = 1 THEN 1
        ELSE 0
    END) AS Churned_Customers,

    ROUND(
        (SUM(CASE
            WHEN IsChurned = 1 THEN 1
            ELSE 0
        END) * 100.0) / COUNT(*),
        2
    ) AS Churn_Rate_Percentage

FROM CustomerSubscriptions

GROUP BY SubscriptionType
ORDER BY Churn_Rate_Percentage DESC;

USE Churn_Analysis;

SELECT
    CustomerID,
    Name,
    SubscriptionType,
    SubscriptionDate,
    DATEDIFF(CURDATE(), SubscriptionDate) AS Subscription_Days
FROM CustomerSubscriptions
ORDER BY SubscriptionDate ASC
LIMIT 10;

USE Churn_Analysis;

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS Age_Group,

    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN IsChurned = 1 THEN 1
        ELSE 0
    END) AS Churned_Customers,

    ROUND(
        SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage

FROM CustomerSubscriptions

GROUP BY Age_Group
ORDER BY MIN(Age);

USE Churn_Analysis;

SELECT *
FROM CustomerSubscriptions;