# Methodology

1. Generate fictional employee master and daily scheduled-shift observations with a fixed random seed.
2. Preserve raw data, including intentional quality defects.
3. Standardize site labels, deduplicate employee-date records (keep first), and exclude the negative scheduled-hours record.
4. Derive worked/absence flags and month.
5. Estimate overtime premium as overtime × hourly cost × 1.5.
6. Estimate positive capacity gap as max(0, estimated workload − actual hours).
7. Aggregate by department, site and month; validate grain, ranges and employee referential integrity.

No imputation is applied. Planned leave remains in the scheduled-shift denominator but is not counted as unplanned absence. The resulting rate is unplanned absence as a share of all valid scheduled shifts.
