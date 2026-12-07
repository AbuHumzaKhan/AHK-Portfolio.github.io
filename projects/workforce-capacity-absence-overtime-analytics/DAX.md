# Power BI DAX Measures

```dax
Scheduled Hours = SUM(ShiftAttendance[scheduled_hours])
Actual Hours = SUM(ShiftAttendance[actual_hours])
Unplanned Absence Shifts = SUM(ShiftAttendance[absence_flag])
Scheduled Shifts = COUNTROWS(ShiftAttendance)
Unplanned Absence Rate = DIVIDE([Unplanned Absence Shifts], [Scheduled Shifts], 0)
Overtime Hours = SUM(ShiftAttendance[overtime_hours])
Modeled Overtime Premium = SUMX(ShiftAttendance, ShiftAttendance[overtime_hours] * RELATED(Employee[hourly_cost]) * 1.5)
Estimated Capacity Gap Hours = SUM(ShiftAttendance[capacity_gap_hours])
Attendance Rate = DIVIDE(SUM(ShiftAttendance[worked_flag]), [Scheduled Shifts], 0)
```

Create Employee (1) → ShiftAttendance (*) on employee_id and Calendar (1) → ShiftAttendance (*) on date. Native PBIX is not supplied.
