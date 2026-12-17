-- run as user1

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