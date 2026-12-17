-- run as user1

SELECT FN_AVG_CATEGORY_TOTAL('Dairy') AS avg_dairy_total FROM dual;

SELECT FN_AVG_CATEGORY_TOTAL('snacks') AS avg_missing_category FROM dual;

SELECT FN_CUSTOMER_SPENDING(1) AS customer_1_spending FROM dual;

SELECT FN_CUSTOMER_SPENDING(999) AS missing_customer_spending FROM dual;

SELECT FN_BEST_SELLING_PRODUCT() AS best_selling_product FROM dual;