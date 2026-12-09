-- RUN AS: USER1

-- 6 Products across 3 categories (Dairy, Bakery, Beverages)
-- Product 1 has high stock (200) for success tests; Product 2 has low stock (3) for -20001 failure tests
insert into products (
   productid,
   name,
   category,
   price,
   stockquantity
) values
   ( products_seq.nextval,
     'Whole Milk 1L',
     'Dairy',
     2.50,
     200 );

insert into products (
   productid,
   name,
   category,
   price,
   stockquantity
) values
   ( products_seq.nextval,
     'Cheddar Cheese',
     'Dairy',
     5.00,
     3 );

insert into products (
   productid,
   name,
   category,
   price,
   stockquantity
) values
   ( products_seq.nextval,
     'Sourdough Bread',
     'Bakery',
     4.00,
     50 );

insert into products (
   productid,
   name,
   category,
   price,
   stockquantity
) values
   ( products_seq.nextval,
     'Croissant Pack',
     'Bakery',
     6.50,
     40 );

insert into products (
   productid,
   name,
   category,
   price,
   stockquantity
) values
   ( products_seq.nextval,
     'Orange Juice 1L',
     'Beverages',
     3.00,
     100 );

insert into products (
   productid,
   name,
   category,
   price,
   stockquantity
) values
   ( products_seq.nextval,
     'Mineral Water 6pk',
     'Beverages',
     4.50,
     150 );

-- 5 Customers (unique Phone numbers)
insert into customers (
   customerid,
   name,
   phone
) values
   ( customers_seq.nextval,
     'Alice Johnson',
     '01011112221' );

insert into customers (
   customerid,
   name,
   phone
) values
   ( customers_seq.nextval,
     'Bob Smith',
     '01011112222' );

insert into customers (
   customerid,
   name,
   phone
) values
   ( customers_seq.nextval,
     'Charlie Brown',
     '01011112223' );

insert into customers (
   customerid,
   name,
   phone
) values
   ( customers_seq.nextval,
     'Diana Prince',
     '01011112224' );

insert into customers (
   customerid,
   name,
   phone
) values
   ( customers_seq.nextval,
     'Ethan Hunt',
     '01011112225' );

commit;