# Power BI Model & Report Instructions

- Employee (1) → ShiftAttendance (*) on employee_id, single direction.
- Calendar (1) → ShiftAttendance (*) on date.
- Keep employee attributes in the dimension; fact grain is employee-date.

## Suggested pages
1. Executive overview: scheduled/actual hours, absence rate, overtime, modeled premium and capacity gap.
2. Department & site: absence rate vs overtime, site comparison and role slicer.
3. Trend: monthly and weekday patterns, absence mix.
4. Exception review: employee ID, department, shift count, absence rate and overtime; restrict access in real deployment.

Native `.pbix` is not included. Import processed CSVs, create relationships and add DAX measures. The employee-level page is illustrative and not a real HR performance tool.
