-- run as user1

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