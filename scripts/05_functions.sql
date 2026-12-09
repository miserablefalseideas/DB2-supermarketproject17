
-- RUN AS: USER1
 CREATE OR REPLACE FUNCTION FN_AVG_CATEGORY_TOTAL ( p_category Products.Category%TYPE)
 RETURN NUMBER
 AS
 v_avg NUMBER;
 BEGIN
 SELECT NVL(AVG(pu.Total),0) into v_avg from Purchases pu join Products pr on pu.ProductID = pr.ProductID where pr.Category = p_category;
 return v_avg;
 END;
/
-----------------------------------------------------------
 
 CREATE OR REPLACE FUNCTION FN_CUSTOMER_SPENDING (p_customer_id Customers.CustomerID%TYPE)
 RETURN NUMBER
 AS
 v_total NUMBER;
 BEGIN
 SELECT NVL(SUM(Total),0) INTO v_total FROM Purchases WHERE CustomerID = p_customer_id;
 RETURN v_total;
 END;
/
 
-----------------------------------------
 CREATE OR REPLACE FUNCTION FN_BEST_SELLING_PRODUCT
 RETURN Products.Name%TYPE
 AS
 v_name Products.Name%TYPE;
 BEGIN
 SELECT pr.Name INTO v_name FROM Purchases pu JOIN Products pr ON pu.ProductID = pr.ProductID
 GROUP BY pr.ProductID, pr.Name ORDER BY SUM(pu.Quantity) DESC, pr.ProductID ASC FETCH FIRST 1 ROW ONLY;
 RETURN v_name;
 EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
    RETURN NULL;
 END;
/