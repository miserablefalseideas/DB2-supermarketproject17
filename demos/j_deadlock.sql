UPDATE Purchases SET Quantity = Quantity WHERE PurchaseID = 2;

UPDATE USER1.Products SET StockQuantity = StockQuantity WHERE ProductID = 5;

UPDATE Products SET StockQuantity = StockQuantity WHERE ProductID = 5;

UPDATE USER1.Purchases SET Quantity = Quantity WHERE PurchaseID = 2;

ROLLBACK;

ROLLBACK;