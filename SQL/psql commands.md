### Top 10 psql Meta Commands
---

PostgreSQL has a command line facility called `psql`. It is used to access PostgreSQL and run various SQL queries in it. This guide has a table of reference commands of the same. 

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-19.0.1-4169E1?logo=postgresql)

Here are the top 10 `psql` meta-commands you will use most often:

| # | Command | What it does | Example |
| --- | --- | --- | --- |
| 1 | `\l` (`\list`) | List all databases on the server (add `+` for sizes and descriptions) | `\l+` |
| 2 | `\c` (`\connect`) | Switch to another database (and optionally a user) | `\c app_db` |
| 3 | `\dt` | List tables in the current schema (add `+` for sizes) | `\dt+` |
| 4 | `\d` | Describe a table, view, index, or sequence (columns, types, constraints) | `\d users` |
| 5 | `\du` | List roles and users with their attributes | `\du` |
| 6 | `\dn` | List schemas in the current database | `\dn` |
| 7 | `\x` | Toggle expanded (vertical) output—essential for wide rows | `\x auto` |
| 8 | `\timing` | Toggle query execution time measurement | `\timing` |
| 9 | `\i` | Execute SQL commands from a local file | `\i seed.sql` |
| 10 | `\q` | Quit `psql` | `\q` |

### Quick extras worth knowing

* **`\copy`** imports or exports CSV files on your client machine (unlike SQL `COPY`, which reads/writes on the server).
* **`\h`** prints PostgreSQL SQL syntax help (for example, `\h ALTER TABLE`), while **`\?`** lists `psql` meta-commands.
