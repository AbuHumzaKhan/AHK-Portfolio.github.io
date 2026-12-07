# Data Dictionary

## shift_attendance — employee-date grain
| Field | Definition |
|---|---|
| shift_date | Scheduled shift date |
| employee_id | Fictional employee key |
| department / site | Organizational dimensions |
| scheduled_hours | Planned shift hours scaled by FTE |
| actual_hours | Recorded worked hours; zero for non-worked statuses |
| overtime_hours | Hours beyond scheduled shift |
| attendance_status | Worked, Sick, Unplanned Leave, Planned Leave |
| workload_hours_estimate | Synthetic estimated work requirement |
| month | YYYY-MM derived from shift_date |
| worked_flag | 1 for Worked |
| absence_flag | 1 for Sick or Unplanned Leave |
| overtime_cost | overtime_hours × hourly_cost × 1.5 |
| capacity_gap_hours | max(0, workload_hours_estimate − actual_hours) |

## employee_master — employee grain
employee_id, department, site, role, employment_type, hire_date, fte, hourly_cost. All identifiers and rates are fictional.
