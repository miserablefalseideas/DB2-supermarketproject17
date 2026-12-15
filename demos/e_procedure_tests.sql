-- RUN AS: USER2
SELECT ProductID, Name, StockQuantity
FROM   USER1.Products
WHERE  ProductID IN (1, 2);

-- successful call
BEGIN
    USER1.REGISTER_PURCHASE(1, 1, 5);
    COMMIT;
END;
/

SELECT ProductID, Name, StockQuantity
FROM   USER1.Products
WHERE  ProductID IN (1, 2);

-- insufficient funds
BEGIN
    USER1.REGISTER_PURCHASE(2, 1, 10);
END;
/

-- quantity <= 0
BEGIN
    USER1.REGISTER_PURCHASE(1, 1, 0);
END;
/

-- product not found
BEGIN
    USER1.REGISTER_PURCHASE(999, 1, 2);
END;
/

-- customer not found
BEGIN
    USER1.REGISTER_PURCHASE(1, 999, 2);
END;
/