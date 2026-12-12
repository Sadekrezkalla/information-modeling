# Relief Convoy: Disaster Logistics (Information Modeling project, idea 10)

The explanation is in **docs/Relief_Convoy_Report.pdf** (simple version, 36 pages).
The earlier long version, with the full SQL script and all sample data printed, is kept as
`docs/Relief_Convoy_Report_Detailed.pdf` (source: `docs/source/report_detailed.md`).

The E-R diagram is also in **docs/ER_Diagram.drawio** (editable in draw.io / diagrams.net or the VS Code
"Draw.io Integration" extension; page 1 = conceptual, page 2 = tables with columns, PK and FK)
and as images: `docs/ER_Diagram_Conceptual.png` / `.svg`.

## Requirements
- Microsoft SQL Server 2022 Express (or Developer), instance `.\SQLEXPRESS`, Windows Authentication
- SQL Server Management Studio (SSMS) 20+
- `sqlcmd` (comes with SQL Server/SSMS; otherwise `winget install sqlcmd`)

## Run
Double-click `run_all.bat` (or `.\run_all.bat` in a terminal; `run_all.bat localhost` for a default instance).
It creates the database `ReliefConvoy`, loads the data, runs the 12 queries and 21 constraint tests,
and saves everything in `outputs/`.

To run by hand in SSMS, open and execute `sql/01_schema.sql`, `02_sample_data.sql`, `03_queries.sql`, `04_constraint_tests.sql` in that order.

## Rebuild the PDF (optional)
Needs Node.js and Chrome or Edge. Run `run_all.bat` first, then:
```
cd docs/source
npm install
node build_report.js
node build_drawio.js      # regenerates docs/ER_Diagram.drawio from the database
```
