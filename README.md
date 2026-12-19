# Migrate Your SQL Server Workloads to PostgreSQL: companion code

Scripts from the book *Migrate Your SQL Server Workloads to PostgreSQL*, Third Edition, by Shameel Ahmed Z.
Every code listing in the book is here as a file you can open, copy and run, so you do not have to retype anything from the page.

The book targets **PostgreSQL 19** and **SQL Server 2025 (version 17.x)**.

Get it with `git clone https://github.com/The-Developer-Space/SqlServerToPgSql-3E.git`, or use the *Code* button on the repository page to download a zip.

## Finding the file for a listing

Each listing in the book has a number (for example *Listing 8.4*) and shows the path of its file in the top right corner of the listing.
Files live in one folder per chapter, and the file name is the listing number plus what the file is:

| In the book | In this repo |
|---|---|
| Listing 3.5, SQL Server | `ch03/3.5-sqlserver.sql` |
| Listing 3.4, PostgreSQL | `ch03/3.4-postgresql.sql` |
| Listing 2.3, shell | `ch02/2.3-shell.sh` |
| Listing 12.8, `pg_hba.conf` | `ch12/12.8-pg_hba.conf` |
| Listing C.1, Appendix C | `appC/C.1-postgresql.sql` |

A SQL Server listing and the PostgreSQL listing that goes with it share a number in the book when they are shown side by side, so
both files carry the same number: `ch03/3.7-sqlserver.sql` and `ch03/3.7-postgresql.sql`.
[INDEX.md](INDEX.md) lists every listing with its section, and each chapter folder has its own README.

There are 186 files: 120 PostgreSQL scripts, 40 SQL Server scripts, and 26 other files (shell commands, configuration excerpts,
an Ansible playbook, a pgbench script, C# snippets).

## Before you run anything

- **Use a scratch database.** Several listings create, alter and drop objects. Never point them at a production server.
- **Many listings are illustrations, not scripts.** The book shows the idea with a fragment: a table name left out, a PL/pgSQL body
  without its function around it, a placeholder in a list. A header comment at the top of such a file says so.
- **The listings assume a sample schema** (`customers`, `orders` and a few more tables). Load it first from [setup/](setup/).
- **Server-wide settings are only shown, not applied for you.** Listings that change server configuration, roles, replication or backups
  are meant to be read and adapted to your environment.
- Some listings need an extension that is installed separately (pgvector, pg_cron, pgTAP, PL/Python), or a PostgreSQL 19 feature.
  The header comment names what the file needs.

## The appendix tables

The tables in Appendices A to E of the book are in [appendix-tables/](appendix-tables/) as CSV, JSON and Excel files: the mapping and reference
tables, the Appendix B templates as fill-in workbooks, the compatibility checklist, and the master migration checklist with a progress sheet.
See [appendix-tables/INDEX.md](appendix-tables/INDEX.md).

## Errata and questions

If a listing does not run on the versions above, open an issue and give the file name, your server version and the error message.
Corrections to the book go in the errata list in this repo as they are confirmed.

## Licence

MIT. See [LICENSE](LICENSE). The scripts are provided as they are, without warranty, and you run them at your own risk.
The tables in `appendix-tables/` are covered by the same licence. The text of the book itself is not.
