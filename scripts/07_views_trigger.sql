-- RUN AS: USER1

-- View 1: Purchase details with Customer Name, Product Name, and Category
create or replace view v_purchases_details as
   select pu.purchaseid,
          pu.purchasedate,
          c.customerid,
          c.name as customername,
          p.productid,
          p.name as productname,
          p.category,
          pu.quantity,
          pu.total
     from purchases pu
     join customers c
   on c.customerid = pu.customerid
     join products p
   on p.productid = pu.productid;

-- View 2: Summary per Product Category
create or replace view v_purchases_summary as
   select p.category,
          count(pu.purchaseid) as numpurchases,
          nvl(
             sum(pu.quantity),
             0
          ) as totalquantity,
          nvl(
             sum(pu.total),
             0
          ) as totalamount
     from purchases pu
     join products p
   on p.productid = pu.productid
    group by p.category;