-- RUN AS: USER2

-- 5 valid purchases covering all 3 categories, 4 customers, and all 3 Part f labels:
-- Quantity >= 10 (BULK PURCHASE), 2-9 (REGULAR), = 1 (SINGLE ITEM)
-- Total = Quantity * Price of each product

insert into user1.purchases (
   purchaseid,
   productid,
   customerid,
   purchasedate,
   quantity,
   total
) values
   ( user1.purchases_seq.nextval,
     1,
     1,
     sysdate,
     12,
     30.00 );

insert into user1.purchases (
   purchaseid,
   productid,
   customerid,
   purchasedate,
   quantity,
   total
) values
   ( user1.purchases_seq.nextval,
     3,
     2,
     sysdate,
     3,
     12.00 );

insert into user1.purchases (
   purchaseid,
   productid,
   customerid,
   purchasedate,
   quantity,
   total
) values
   ( user1.purchases_seq.nextval,
     5,
     3,
     sysdate,
     5,
     15.00 );

insert into user1.purchases (
   purchaseid,
   productid,
   customerid,
   purchasedate,
   quantity,
   total
) values
   ( user1.purchases_seq.nextval,
     4,
     1,
     sysdate,
     1,
     6.50 );

insert into user1.purchases (
   purchaseid,
   productid,
   customerid,
   purchasedate,
   quantity,
   total
) values
   ( user1.purchases_seq.nextval,
     6,
     4,
     sysdate,
     1,
     4.50 );

commit;