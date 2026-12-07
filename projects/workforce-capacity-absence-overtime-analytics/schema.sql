PRAGMA foreign_keys = ON;
CREATE TABLE employee (
 employee_id TEXT PRIMARY KEY, department TEXT NOT NULL, site TEXT NOT NULL,
 role TEXT NOT NULL, employment_type TEXT NOT NULL, hire_date TEXT NOT NULL,
 fte REAL NOT NULL CHECK(fte > 0 AND fte <= 1), hourly_cost REAL NOT NULL CHECK(hourly_cost >= 0)
);
CREATE TABLE shift_attendance (
 shift_date TEXT NOT NULL, employee_id TEXT NOT NULL,
 scheduled_hours REAL NOT NULL CHECK(scheduled_hours >= 0),
 actual_hours REAL NOT NULL CHECK(actual_hours >= 0),
 overtime_hours REAL NOT NULL CHECK(overtime_hours >= 0),
 attendance_status TEXT NOT NULL,
 workload_hours_estimate REAL NOT NULL CHECK(workload_hours_estimate >= 0),
 worked_flag INTEGER NOT NULL, absence_flag INTEGER NOT NULL,
 PRIMARY KEY(shift_date, employee_id),
 FOREIGN KEY(employee_id) REFERENCES employee(employee_id)
);
