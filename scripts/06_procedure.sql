CREATE OR REPLACE PROCEDURE REGISTER_PURCHASE(p_product_id  Products.ProductID%TYPE,
                                              p_customer_id Customers.CustomerID%TYPE,
                                              p_quantity    Purchases.Quantity%TYPE)
    AS
    v_price Products.PRICE%TYPE;
    v_stock Products.StockQuantity%TYPE;
    v_customer_count NUMBER;
    BEGIN

        IF p_quantity <= 0 OR p_quantity IS NULL THEN
            RAISE_APPLICATION_ERROR(-20002, 'Invalid quantity, must be greater than 0');
        END IF;

        BEGIN
            SELECT Price, StockQuantity INTO v_price, v_stock FROM Products WHERE ProductID = p_product_id;
            EXCEPTION
                WHEN NO_DATA_FOUND THEN
                    RAISE_APPLICATION_ERROR(-20003, 'Couldnt find product');
        END;

        SELECT COUNT(*) INTO v_customer_count FROM Customers WHERE CustomerID = p_customer_id;        
        IF v_customer_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20004, 'Customer not found');
        END IF;
        
        IF v_stock < p_quantity THEN
            RAISE_APPLICATION_ERROR(-20001, 'Insufficient stock available.');
        END IF;

        INSERT INTO Purchases(PurchaseID, ProductID, CustomerID, PurchaseDate, Quantity, Total)
        VALUES(PURCHASES_SEQ.NEXTVAL, p_product_id, p_customer_id, SYSDATE, p_quantity, p_quantity * v_price);

        UPDATE Products
        SET StockQuantity = StockQuantity - p_quantity
        WHERE productID = p_product_id;
    END;
    /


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

-- Run as USER1
SET SERVEROUTPUT ON;
DECLARE
    v_label VARCHAR2(20);
BEGIN
    FOR rec IN (
        SELECT p.PurchaseID,
               c.Name  AS customer_name,
               pr.Name AS product_name,
               pr.Category,
               p.PurchaseDate,
               p.Quantity,
               p.Total
        FROM   Purchases p
        JOIN   Customers c  ON p.CustomerID = c.CustomerID
        JOIN   Products  pr ON p.ProductID  = pr.ProductID
        ORDER BY p.PurchaseID
    ) LOOP
        IF rec.Quantity >= 10 THEN
            v_label := 'BULK PURCHASE';
        ELSIF rec.Quantity BETWEEN 2 AND 9 THEN
            v_label := 'REGULAR';
        ELSE
            v_label := 'SINGLE ITEM';
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'Customer: ' || rec.customer_name ||
            ' | Product: ' || rec.product_name ||
            ' (' || rec.Category || ')' ||
            ' | Date: ' || TO_CHAR(rec.PurchaseDate, 'YYYY-MM-DD') ||
            ' | Qty: ' || rec.Quantity ||
            ' | Total: ' || rec.Total ||
            ' | Type: ' || v_label
        );
    END LOOP;
END;
/