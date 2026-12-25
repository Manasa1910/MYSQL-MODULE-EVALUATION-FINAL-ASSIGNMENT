USE ecomm;
SELECT AVG(WarehouseToHome)
FROM customer_churn;
UPDATE customer_churn
SET WarehouseToHome = 16
WHERE WarehouseToHome IS NULL;
DESCRIBE customer_churn;
SELECT AVG(HoursSpentOnApp)
FROM customer_churn;
UPDATE customer_churn
SET Hoursspent = 3
WHERE Hoursspent IS NULL;
DESCRIBE customer_churn
UPDATE customer_churn
SET HoursSpentOnApp = 3
WHERE HoursSpentOnApp IS NULL;
SELECT AVG(OrderAmountHikeFromlastYear)
FROM customer_churn;
UPDATE customer_churn
SET OrderAmountHikeFromlastYear = 16
WHERE OrderAmountHikeFromlastYear IS NULL;
SELECT AVG(DaySinceLastOrder)
FROM customer_churn;
UPDATE customer_churn
SET DaySinceLastOrder = 5
WHERE DaySinceLastOrder IS NULL
SELECT Tenure, COUNT(*) AS frequency
FROM customer_churn
WHERE Tenure IS NOT NULL
GROUP BY Tenure
ORDER BY frequency DESC
LIMIT 1;
UPDATE customer_churn
SET Tenure = 1
WHERE Tenure IS NULL;
SELECT CouponUsed, COUNT(*) AS frequency
FROM customer_churn
WHERE CouponUsed IS NOT NULL
GROUP BY CouponUsed
ORDER BY frequency DESC
LIMIT 1;
UPDATE customer_churn
SET CouponUsed = 1
WHERE CouponUsed IS NULL;
SELECT OrderCount, COUNT(*) AS frequency
FROM customer_churn
WHERE OrderCount IS NOT NULL
GROUP BY OrderCount
ORDER BY frequency DESC
LIMIT 1;
UPDATE customer_churn
SET OrderCount = 2
WHERE OrderCount IS NULL;
DELETE FROM customer_churn
WHERE WarehouseToHome > 100
UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';
UPDATE customer_churn
SET PreferredOrderCat = 'Mobile Phone'
WHERE PreferredOrderCat = 'Mobile';
UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';
UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';
UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';
SELECT Complain, ComplaintReceived
FROM customer_churn
LIMIT 10;
SELECT Churn, ChurnStatus
FROM customer_churn
LIMIT 10;
UPDATE customer_churn
SET ChurnStatus = CASE
    WHEN Churn = 1 THEN 'Churned'
    WHEN Churn = 0 THEN 'Active'
END;
SELECT Churn, ChurnStatus
FROM customer_churn
LIMIT 10;
ALTER TABLE customer_churn
DROP COLUMN Churn,
DROP COLUMN Complain;
SELECT ChurnStatus, COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY ChurnStatus;
SELECT
    AVG(Tenure) AS AverageTenure,
    SUM(CashbackAmount) AS TotalCashback
FROM customer_churn
WHERE ChurnStatus = 'Churned';
SELECT
    ROUND(
        SUM(CASE WHEN ComplaintReceived = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS ComplaintPercentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';
SELECT
    CityTier,
    COUNT(*) AS ChurnedCustomerCount
FROM customer_churn
WHERE ChurnStatus = 'Churned'
  AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY ChurnedCustomerCount DESC
LIMIT 1;
SELECT
    PreferredPaymentMode,
    COUNT(*) AS CustomerCount
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY CustomerCount DESC
LIMIT 1;
SELECT
    SUM(OrderAmountHikeFromlastYear) AS TotalOrderAmountHike
FROM customer_churn
WHERE MaritalStatus = 'Single'
  AND PreferredLoginDevice = 'Mobile Phone';
  SELECT
    AVG(NumberOfDeviceRegistered) AS AverageDevicesRegistered
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';
SELECT
    CityTier,
    COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY CityTier
ORDER BY CustomerCount DESC
LIMIT 1;
SELECT
    Gender,
    SUM(CouponUsed) AS TotalCouponsUsed
FROM customer_churn
GROUP BY Gender
ORDER BY TotalCouponsUsed DESC
LIMIT 1;
SELECT
    PreferredOrderCat,
    COUNT(*) AS CustomerCount,
    MAX(HoursSpentOnApp) AS MaximumHoursSpent
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY CustomerCount DESC;
SELECT
    SUM(OrderCount) AS TotalOrderCount
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
AND SatisfactionScore = (
    SELECT MAX(SatisfactionScore)
    FROM customer_churn
);
SELECT
    AVG(SatisfactionScore) AS AverageSatisfactionScore
FROM customer_churn
WHERE ComplaintReceived = 'Yes';
SELECT DISTINCT
    PreferredOrderCat
FROM customer_churn
WHERE CouponUsed > 5;
SELECT
    PreferredOrderCat,
    AVG(CashbackAmount) AS AverageCashback
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY AverageCashback DESC
LIMIT 3;
SELECT DISTINCT
    PreferredPaymentMode
FROM customer_churn
WHERE Tenure = 10
  AND OrderCount > 500;
  SELECT COUNT(*) AS CustomerCount
FROM customer_churn
WHERE Tenure = 10
  AND OrderCount > 500;
  SELECT
    PreferredPaymentMode,
    AVG(Tenure) AS AverageTenure,
    SUM(OrderCount) AS TotalOrders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING AVG(Tenure) = 10
   AND SUM(OrderCount) > 500;
   SELECT
    PreferredPaymentMode,
    ROUND(AVG(Tenure), 0) AS AverageTenure,
    SUM(OrderCount) AS TotalOrders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING ROUND(AVG(Tenure), 0) = 10
   AND SUM(OrderCount) > 500;
   SELECT
    CASE
        WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
        WHEN WarehouseToHome <= 10 THEN 'Close Distance'
        WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
        ELSE 'Far Distance'
    END AS DistanceCategory,
    ChurnStatus,
    COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY DistanceCategory, ChurnStatus
ORDER BY
    CASE DistanceCategory
        WHEN 'Very Close Distance' THEN 1
        WHEN 'Close Distance' THEN 2
        WHEN 'Moderate Distance' THEN 3
        WHEN 'Far Distance' THEN 4
    END;
    SELECT *
FROM customer_churn
WHERE MaritalStatus = 'Married'
  AND CityTier = 1
  AND OrderCount > (
      SELECT AVG(OrderCount)
      FROM customer_churn
  );
  USE ecomm;

CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT
);
INSERT INTO customer_returns
(ReturnID, CustomerID, ReturnDate, RefundAmount)
VALUES
(1001, 50022, '2023-01-01', 2130),
(1002, 50316, '2023-01-23', 2000),
(1003, 51099, '2023-02-14', 2290),
(1004, 52321, '2023-03-08', 2510),
(1005, 52928, '2023-03-20', 3000),
(1006, 53749, '2023-04-17', 1740),
(1007, 54206, '2023-04-21', 3250),
(1008, 54838, '2023-04-30', 1990);
SELECT
    cr.ReturnID,
    cr.CustomerID,
    cr.ReturnDate,
    cr.RefundAmount,
    cc.*
FROM customer_returns cr
JOIN customer_churn cc
    ON cr.CustomerID = cc.CustomerID
WHERE cc.ChurnStatus = 'Churned'
  AND cc.ComplaintReceived = 'Yes'