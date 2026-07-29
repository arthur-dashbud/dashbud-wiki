---
title: "ERP Connectivity Research"
visibility: private
---

# ERP/Legacy System Connectivity Research

**Ticket:** MKT-51L
**Goal:** Understand how to connect to legacy ERP/EMR/POS systems — for product roadmap and for accurate marketing claims about data source support.

## Background

Dashbud currently supports:
- **Direct database connections:** PostgreSQL, MySQL, SQL Server
- **Cloud sources:** Google Sheets
- **File import:** CSV upload (including auto-append via Google Drive)

Our first real customer (Omega Molding) runs IBM Informix as their ERP database. They export CSVs to Google Drive, which Dashbud picks up via auto-append. They weren't eager to try a direct connection — unclear whether that's a technical barrier or comfort level.

We need to understand, for each major legacy platform: what's the realistic path to getting data into Dashbud? This informs both what we build next and what we can honestly claim on the website's data source panel.

## Research approach

For each platform below, answer these questions:

### 1. What is the system's database layer?
- What RDBMS does it sit on? (e.g., SAP uses HANA, Oracle EBS uses Oracle DB, etc.)
- Is the database directly accessible, or locked behind the application layer?
- What drivers/protocols are available? (ODBC, JDBC, native, REST API)

### 2. What's the realistic connectivity path?
Rate each platform on a spectrum:
- **Direct SQL** — we can connect to the underlying DB and query tables (like we do with Postgres/MySQL/SQL Server today)
- **API** — the vendor provides a REST/SOAP API we could build a connector for
- **Export/import** — the realistic path is scheduled exports (CSV, flat file) that Dashbud ingests
- **ETL/middleware required** — needs something like Fivetran, Airbyte, or a custom integration layer

### 3. What do users actually do in practice?
- How do mid-market companies typically get data out of this system for reporting?
- Is direct DB access common, or do most companies use exports/ETL?
- Are there licensing/permission barriers to direct DB access?

### 4. What do competitors claim?
- Do BI tools (ThoughtSpot, Sigma, Power BI, Tableau) claim native connectors for this?
- What do ETL tools (Fivetran, Airbyte, Stitch) support?
- Is anyone doing what we'd want to do (direct connection from an analytics tool)?

## Platforms to research

### ERP systems (priority order)
1. **IBM Informix** — our actual customer case. Start here.
2. **SAP** (ECC, S/4HANA, Business One) — biggest name in ERP
3. **Oracle EBS / JD Edwards** — common in mid-market manufacturing
4. **Microsoft Dynamics** (GP, NAV, 365 Business Central) — mid-market staple
5. **Sage** (50, 100, Intacct) — common in SMB/mid-market
6. **NetSuite** — has REST API, likely easier
7. **Epicor** — manufacturing-focused
8. **Infor** (CloudSuite, Lawson) — mid-market/manufacturing

### EMR systems (secondary)
9. **Epic** — dominant in healthcare
10. **Cerner / Oracle Health**
11. **Athenahealth**

### POS systems (secondary)
12. **Square**
13. **Toast**
14. **Lightspeed**
15. **Clover**

## Output files

Save each platform's research as a separate markdown file in this directory:
- `ibm-informix.md`, `sap.md`, `oracle.md`, etc.
- Use `visibility: private` in frontmatter for all files
- Include sources/links where possible

When the research is complete (or a meaningful chunk is done), create a `summary.md` with:
- A connectivity matrix (platform vs. connection method)
- Recommendations: which to market as "connect directly" vs. "import from"
- Priority order for building connectors
- What the website data source panel should say

## Notes
- Be specific about versions — SAP ECC is very different from S/4HANA
- "We can connect to the underlying database" is not the same as "we should" — licensing, support contracts, and data model complexity all matter
- Mid-market companies (50-500 employees, $10M-$500M revenue) are our target — their IT resources and budgets are different from enterprise
- The PE portfolio company angle matters: these are often underinvested in tech, running older versions, with limited IT staff
