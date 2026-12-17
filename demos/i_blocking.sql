UPDATE Purchases SET Quantity = Quantity WHERE PurchaseID = 1; -- 1) user1

UPDATE USER1.Purchases SET Quantity = Quantity WHERE PurchaseID = 1; -- 2) user2

SELECT username,  -- 3,5) sys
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

COMMIT; -- 4) user1

COMMIT; 