# Methodology

1. Define the finance decision and KPI denominators.
2. Model customers, invoices, disputes and collection actions at separate grains.
3. Validate invoice-level reconciliation: invoice amount - collection amount - balance = 0.
4. Analyze aging buckets, industries, account tiers and top overdue accounts.
5. Keep event tables separate from invoice financial aggregation to prevent join multiplication.
6. Translate evidence into collection, credit-policy and billing-process actions.
7. Validate the final package with automated data tests.

**Important:** this is a portfolio simulation, not an accounting statement or real receivables forecast.
