

-- RUN AS: USER1

-- (existing category)
SELECT FN_AVG_CATEGORY_TOTAL('Dairy') AS avg_dairy_total FROM dual;

--  (non-existent category -> returns 0)
SELECT FN_AVG_CATEGORY_TOTAL('snacks') AS avg_missing_category FROM dual;

-- (existing customer)
SELECT FN_CUSTOMER_SPENDING(1) AS customer_1_spending FROM dual;

--(non-existent customer -> returns 0)
SELECT FN_CUSTOMER_SPENDING(999) AS missing_customer_spending FROM dual;

-------------------------------------
SELECT FN_BEST_SELLING_PRODUCT() AS best_selling_product FROM dual;