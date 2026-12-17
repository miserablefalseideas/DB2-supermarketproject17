-- run as user1

insert into Purchases (PurchaseID, ProductID, CustomerID, PurchaseDate, Quantity, Total) values (PURCHASES_SEQ.NEXTVAL, 3, 5, SYSDATE, 2, 8.00);
update Purchases set Quantity = 3, Total = 12.00 where PurchaseID = (select max(PurchaseID) from Purchases);
select * from Purchases_Log order by LogID;
commit;