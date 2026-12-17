UPDATE Purchases SET Quantity = Quantity WHERE PurchaseID = 2;  -- 1) user1

UPDATE USER1.Products SET StockQuantity = StockQuantity WHERE ProductID = 5;  -- 2) user2

UPDATE Products SET StockQuantity = StockQuantity WHERE ProductID = 5;  -- 3) user1

UPDATE USER1.Purchases SET Quantity = Quantity WHERE PurchaseID = 2;  -- 4) user2

ROLLBACK;

ROLLBACK;