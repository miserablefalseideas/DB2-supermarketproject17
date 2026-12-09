-- RUN AS: USER1

SELECT c.CustomerID,c.Name AS CustomerName,c.Phone,COUNT(pu.PurchaseID) AS PurchaseCount,NVL(SUM(pu.Quantity), 0) AS TotalItemsBought,NVL(SUM(pu.Total), 0) AS TotalSpending
FROM Customers c
LEFT JOIN Purchases pu
ON pu.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.Name, c.Phone
ORDER BY TotalSpending DESC, PurchaseCount DESC, c.CustomerID ASC;