# Project 17 – Supermarket POS (Oracle)

This repo holds the SQL and PL/SQL scripts for our Database course project.

Each of us runs Oracle on our own laptop, so there is no shared database. We share the scripts instead. If you run them in order on a fresh database, you end up with exactly the same database as everyone else.

## Getting set up

Install Oracle AI Database Free (or the Docker `database/free` image) plus SQL Developer or the Oracle SQL Developer extension for VS Code.

Create a connection called `SYS_PDB`: user `sys`, role SYSDBA, host `localhost`, port `1521`, and service name `FREEPDB1`. Use `FREEPDB1`, not `FREE`. Use your own SYS password and never put it in any file here.

Turn autocommit off. In SQL Developer it's under Tools → Preferences → Database → Advanced. Parts e, i and j depend on it.

Later you'll also add connections for `MANAGER_USER`, `USER1` and `USER2`, all with the default role.

Always run a file as a whole script (F5), not one statement at a time.

## Names we agreed on

The accounts are `MANAGER_USER`, `MANAGER_ROLE`, `USER1` and `USER2`. The passwords are `ManagerPass1`, `User1Pass1` and `User2Pass1`. USER2's password becomes `User2Pass2` after part c, so `09_user2_inserts.sql` connects with the new one.

The sequences are `PRODUCTS_SEQ`, `CUSTOMERS_SEQ`, `PURCHASES_SEQ` and `PURCHASES_LOG_SEQ`. The tables are `Products`, `Customers`, `Purchases` and `Purchases_LOG`. The views are `V_Purchases_DETAILS` and `V_Purchases_SUMMARY`, and the procedure is `REGISTER_PURCHASE`.

These are still proposals. Once the group confirms them, nobody changes them.

## Run order

Run the files in `scripts/` in number order:

1. `01_dba.sql` as SYS (Team 1)
2. `02_manager.sql` as MANAGER_USER (Team 1)
3. `03_tables.sql` as USER1 (Team 2A)
4. `04_reference_data.sql` as USER1 (Team 2B)
5. `05_functions.sql` as USER1 (Team 3)
6. `06_procedure.sql` as USER1 (Team 3)
7. `07_views_trigger.sql` as USER1 (Team 2)
8. `08_user1_grants.sql` as USER1 (Team 1)
9. `09_user2_inserts.sql` as USER2 (Team 2B)
10. `10_tests_and_demos.sql`, where each team adds its own section

To start over, run `00_reset.sql` as SYS first. Disconnect the other accounts before you do, or the drops fail.

Demo scripts go in `demos/`, and screenshots go in `outputs/`.

## How we work

Pull before you run anything, so you're building from the latest version.

Each file has one owner, and only the owner edits it. If you need a change in someone else's file, ask them.

Every file starts with a `-- RUN AS:` line saying which account runs it.

Only push a file once it runs cleanly from a fresh database with no ORA- errors.

Every PL/SQL block, procedure, function and trigger ends with a `/` on its own line. Anything USER2 runs must write the table owner first, like `USER1.Purchases`.
