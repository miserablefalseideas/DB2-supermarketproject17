-- RUN AS: USER1

select *
  from products
 order by productid;
select *
  from customers
 order by customerid;
select *
  from purchases
 order by purchaseid;

select uc.table_name,
       uc.constraint_name,
       uc.constraint_type,
       ucc.column_name,
       uc.search_condition,
       uc.r_constraint_name
  from user_constraints uc
  left join user_cons_columns ucc
on uc.constraint_name = ucc.constraint_name
 where uc.table_name in ( 'PRODUCTS',
                          'CUSTOMERS',
                          'PURCHASES',
                          'PURCHASES_LOG' )
 order by uc.table_name,
          uc.constraint_type,
          uc.constraint_name,
          ucc.position;