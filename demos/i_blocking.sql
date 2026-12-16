UPDATE Purchases SET Quantity = Quantity WHERE PurchaseID = 1; -- 1) USER1

UPDATE USER1.Purchases SET Quantity = Quantity WHERE PurchaseID = 1; -- 2) USER2

SELECT username,  -- 3) SYS_PDB
       sid,
       serial#,
       event,
       blocking_session,
       CASE
          WHEN blocking_session IS NOT NULL THEN 'WAITER (blocked by SID ' || blocking_session || ')'
          WHEN sid IN (SELECT blocking_session
                       FROM   v$session
                       WHERE  blocking_session IS NOT NULL) THEN 'BLOCKER'
          ELSE '-'
       END AS lock_role
FROM   v$session
WHERE  username IN ('USER1', 'USER2')
ORDER  BY username, sid;

COMMIT; -- 4) USER1

COMMIT;