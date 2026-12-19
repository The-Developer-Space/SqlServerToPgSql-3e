# Sample schema

Most listings in the book are written against an imagined orders system: `customers`, `orders`, `order_items`, and a few helper tables.
These two files create a small version of it so the listings have something to run against. They are not a complete or realistic
application, only enough structure for the examples to find their tables and columns.

| File | Use |
|---|---|
| `sample-schema-postgresql.sql` | Run in an empty PostgreSQL database, for example `psql -d scratch -f setup/sample-schema-postgresql.sql` |
| `sample-schema-sqlserver.sql` | Run in an empty SQL Server database, for example `sqlcmd -d Scratch -i setup/sample-schema-sqlserver.sql` |
| `roles-postgresql.sql` | Optional. Creates the dummy roles that the chapter 12 listings grant to |
| `roles-postgresql-drop.sql` | Removes those roles again |

Use a scratch database. Some listings create objects with the same names as objects in the sample schema. When that happens the listing's
own definition is the one the book discusses, so drop the sample object first.
