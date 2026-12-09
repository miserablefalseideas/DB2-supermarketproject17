-- RUN AS: SYS  (connection SYS_PDB, Role = SYSDBA, Service name = FREEPDB1)
-- FILE:   00_reset.sql
-- TEAM:   shared
-- PURPOSE: wipe the project so 01 -> 09 can be re-run from zero.
--
-- BEFORE RUNNING:
--   Disconnect MANAGER, USER1 and USER2 in SQL Developer
--   (right-click each connection -> Disconnect), or DROP USER fails with ORA-01940.
--
-- EXPECTED ON A FRESH DATABASE (nothing to drop yet) - harmless:
--   ORA-01918: user does not exist
--   ORA-01919: role does not exist
--
-- Run with F5.

-- CASCADE also drops everything the user owns (tables, sequences, views, trigger, ...).
-- USER2 first, then USER1 (owner of all objects), then the Manager, then the role.
DROP USER user2 CASCADE;
DROP USER user1 CASCADE;
DROP USER manager_user CASCADE;
DROP ROLE manager_role;

-- Check: should return no rows.
SELECT username
FROM   dba_users
WHERE  username IN ('MANAGER_USER', 'USER1', 'USER2');
