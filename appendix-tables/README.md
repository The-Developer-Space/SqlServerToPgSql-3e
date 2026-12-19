# Appendix tables

The tables in the appendices of *Migrate Your SQL Server Workloads to PostgreSQL, Third Edition*, as files you can sort, search, filter and fill in.

- **`excel/`** has workbooks. `appendix-A-reference-tables.xlsx` holds the lookup tables of Appendix A, one sheet each.
  The Appendix B templates (B.1 to B.9) are here as fill-in workbooks, and the master checklist (E.1) has a Progress sheet.
  Yellow cells are for your entries. Where the book shows tick boxes, the cell offers the same options as a dropdown, and you can still type anything.
- **`csv/`** has one comma-separated file per table, named after its section in the book, for example `A.1-data-type-mapping.csv`.
  The files are UTF-8 with a byte order mark so that Excel opens them correctly.
- **`json/`** has the reference tables (A.1 to A.11, C.2 and E.2) as arrays of objects, for scripts, search tools and AI assistants.

[INDEX.md](INDEX.md) lists every file with its section. The files are generated from the manuscript, so they match the printed tables.
Where a table spans a section number with more than one part, the part name is added to the file name (for example `B.3-cutover-runbook-cutover-steps.csv`).

## Versions

Use the tag that matches your edition. The third edition's tables are in the tag `3e`. Later corrections are listed in the errata.

## Licence

MIT, the same as the scripts in the rest of this repository. See [../LICENSE](../LICENSE).
