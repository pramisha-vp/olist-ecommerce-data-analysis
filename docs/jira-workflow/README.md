# Jira Scrum Workflow — Olist E-Commerce Analytics (`OLIST`)

This folder documents the Agile/Scrum governance layer added on top of the existing Olist E-Commerce Analytics repository (Python data cleaning + SQL/BI workflows).

## Scope & Governance Note
- **Tool:** Jira (Team-managed Scrum space, key: `OLIST`)
- **Role:** Requirements decomposition, sprint tracking, defect logging, and verification sign-offs
- **Important boundary:** Jira does not connect directly to MySQL; SQL/Python scripts execute locally and verification results are recorded in Jira tickets as an audit trail.

## Epic Architecture
1. `OLIST-1` — Database & Schema Setup
2. `OLIST-2` — CSV Ingestion & Staging
3. `OLIST-3` — Data Cleaning
4. `OLIST-4` — Data Quality & Reconciliation
5. `OLIST-5` — Curated `order_features` Mart & BI Handoff

## Sprint 1 Delivery (`OLIST-6` to `OLIST-12`)
- **Status:** All 7 sprint items moved to **Done** (`To Do: 0`, `In Progress: 0`, `Done: 7`).
- **Includes:** Schema creation, CSV ingestion, timestamp/numeric cleaning, coordinate rounding, and defect tickets for duplicate SQL statements.

## Board & Dashboard Evidence
### Sprint 1 Board (All Items Done)
![Sprint 1 Done](01-sprint-1-done.png)

### Completed Sprint / Backlog View
![Sprint Completed](02-sprint-completed.png)

### Project Summary Dashboard
![Summary Dashboard](03-summary-dashboard.png)
