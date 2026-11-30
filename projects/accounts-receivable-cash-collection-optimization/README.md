# Accounts Receivable & Cash Collection Optimization

A finance/working-capital analytics portfolio project focused on turning invoice-level data into collection priorities, aging exposure, dispute signals and account-management actions.

**Business decision:** Which receivables should the collections team prioritize, and where are billing or credit processes contributing to avoidable cash delays?

## Modeled snapshot
- 18,000 synthetic invoices
- Snapshot: 31 October 2026
- Invoice value: $174,631,336.90
- Open AR: $20,672,950.18
- Overdue AR: $5,879,894.01
- 90+ AR: $1,459,524.57
- Collection rate: 88.2%
- Dispute rate: 8.3%

## What this project demonstrates
Python EDA and QA, analytical SQL/SQLite, Excel modeling and charts, Power BI-ready DAX/Power Query/model design, and an executive HTML report.

## Key findings
- The top 20 customer accounts represent 41.8% of overdue AR, supporting a value-weighted collection queue.
- Retail has the largest modeled overdue exposure at $991,861.
- 90+ day balances total $1.46M and should be treated as a priority escalation pool.
- Disputes affect 8.3% of invoices and should be analyzed as an upstream billing/process issue, not only a collections issue.

## Data provenance
All data is synthetic and generated specifically for this project with fixed seed 20261130. No real customer, invoice, payment or accounting-system data is used.

## Credits
Created by: Abu Humza Khan
GitHub profile: https://github.com/AbuHumzaKhan
LinkedIn profile: https://www.linkedin.com/in/abu-humza-khan/
Source: ChatGPT
Design Idea: ChatGPT