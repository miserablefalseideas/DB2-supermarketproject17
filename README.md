# Project 17 – Supermarket POS (Oracle)

SQL / PL/SQL scripts for the Database course project.
Each teammate runs Oracle on their own laptop. **We share scripts, not databases.**
Running the scripts in order rebuilds the same database on any laptop.

## Setup (once per person)

| Item | Value |
|---|---|
| Database | Oracle AI Database Free (or Docker `database/free`) |
| Connect to | `localhost` : `1521` / Service name **`FREEPDB1`** (not `FREE`) |
| `SYS_PDB` connection | user `sys`, Role **SYSDBA**, your own password (never commit it) |
| Autocommit | **OFF** (SQL Developer: Tools → Preferences → Database → Advanced) |
| Other connections | `MANAGER`, `USER1`, `USER2`: Role = **default** |
| Run scripts with | **F5** (whole script), not Ctrl+Enter |

## Frozen names (proposed – confirm in the group, then don't change)

| Item | Value |
|---|---|
| Accounts | `MANAGER_USER`, `MANAGER_ROLE`, `USER1`, `USER2` |
| Passwords | MANAGER_USER / `ManagerPass1` · USER1 / `User1Pass1` · USER2 / `User2Pass1` → after part c: `User2Pass2` |
| Sequences | `PRODUCTS_SEQ`, `CUSTOMERS_SEQ`, `PURCHASES_SEQ`, `PURCHASES_LOG_SEQ` |
| Tables | `Products`, `Customers`, `Purchases`, `Purchases_LOG` |
| Views | `V_Purchases_DETAILS`, `V_Purchases_SUMMARY` |
| Procedure | `REGISTER_PURCHASE` |

## Run order

| # | File | Run as | Team |
|---|---|---|---|
| 00 | `scripts/00_reset.sql` | SYS | shared (only to start over) |
| 01 | `scripts/01_dba.sql` | SYS | 1 |
| 02 | `scripts/02_manager.sql` | MANAGER_USER | 1 |
| 03 | `scripts/03_tables.sql` | USER1 | 2A |
| 04 | `scripts/04_reference_data.sql` | USER1 | 2B |
| 05 | `scripts/05_functions.sql` | USER1 | 3 |
| 06 | `scripts/06_procedure.sql` | USER1 | 3 |
| 07 | `scripts/07_views_trigger.sql` | USER1 | 2 |
| 08 | `scripts/08_user1_grants.sql` | USER1 | 1 |
| 09 | `scripts/09_user2_inserts.sql` | USER2 | 2B |
| 10 | `scripts/10_tests_and_demos.sql` | per section | all |

Demos and screenshots: `demos/` (scripts) and `outputs/` (screenshots, named like `b_tables.png`).

## Rules

1. **Pull before you run.** Rebuild with `00_reset` → `01` … `09`.
2. **One owner per file.** Edit only your own files. Ask the owner for changes.
3. Every file starts with `-- RUN AS: <account>`.
4. A file is pushed only if it runs with **no ORA- errors** on a fresh database.
5. Never commit your SYS password.
6. Every PL/SQL block, procedure, function and trigger ends with `/` on its own line.
7. USER2 always writes `USER1.<table>`.
