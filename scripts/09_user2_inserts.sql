-- run as user2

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