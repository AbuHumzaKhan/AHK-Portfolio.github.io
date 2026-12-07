# Workforce Capacity, Absence & Overtime Analytics

**Project 12 | Python · SQL (SQLite) · Excel · Power BI assets · HTML**

A workforce operations case study for understanding scheduled capacity, unplanned absence, overtime concentration and estimated workload gaps across departments and sites.

## Business decisions
- Which departments/sites require roster and capacity review?
- Where are overtime hours and modeled premium costs concentrated?
- Are monthly absence patterns changing?
- Which teams may benefit from cross-training or shift-coverage options?

## Dataset and provenance
Entirely synthetic data generated on **7 December 2026** using Python/NumPy seed `20261207`. Fictional employees, sites, roles and hourly costs; no external source or real personal data. Coverage: 1 July–30 November 2026. Raw data contains three duplicate employee-date rows, one inconsistent site label and one invalid negative scheduled-hours value for auditable cleaning.

## Headline metrics
- Valid shift rows: **54,515**
- Employees: **480**
- Unplanned absence rate: **8.98%**
- Overtime hours: **30,910.4**
- Modeled overtime premium: **$1,107,959.00**
- Estimated positive capacity gap: **65,838.9 hours**

## Business findings
- Customer Support has the highest modeled unplanned absence rate (**10.95%**); Finance is lowest (**7.25%**).
- Logistics contributes the most overtime (**7,983.3 hours**).
- August 2026 has the highest modeled absence rate (**9.37%**).
- Modeled overtime premium is a planning estimate, not payroll actual.
- Capacity gap is a workload proxy, not measured backlog.

## Stack and assets
Python reproducible pipeline and QA; SQL/SQLite schema, loader and business queries; Excel workbook with formulas/charts; Power BI DAX, Power Query M and model/report guide; standalone HTML dashboard.

Native Power BI `.pbix` is **not generated**. This folder is a portfolio showcase; the full dataset, workbook, SQLite-ready source and test bundle are available in the downloadable project archive.

## KPI definitions
- Unplanned absence rate = sick + unplanned leave shifts / all valid scheduled shifts. Planned leave is excluded from numerator.
- Attendance rate = worked shifts / all valid scheduled shifts.
- Modeled overtime premium = overtime hours × hourly cost × 1.5.
- Estimated capacity gap = sum of max(0, workload estimate − actual hours).

## Limitations
Synthetic descriptive data only. No causal inference. Workload estimate is synthetic and should be replaced with operational volume data before staffing decisions. Premium cost must be reconciled with payroll. Employee-level outputs require access controls and HR governance in real deployments.

## Credits
- Created by: Abu Humza Khan
- GitHub profile: https://github.com/AbuHumzaKhan
- LinkedIn profile: https://www.linkedin.com/in/abu-humza-khan/
- Source: ChatGPT
- Design Idea: ChatGPT

## Change log
- 2026-12-07 — Initial release and QA-validated portfolio showcase.
