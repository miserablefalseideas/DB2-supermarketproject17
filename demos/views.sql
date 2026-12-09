-- RUN AS: USER1

select *
  from v_purchases_details
 order by purchaseid;
select *
  from v_purchases_summary
 order by category;