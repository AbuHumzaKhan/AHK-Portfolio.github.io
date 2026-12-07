-- Department scorecard
SELECT e.department, COUNT(*) AS scheduled_shifts,
       SUM(s.absence_flag)*1.0/COUNT(*) AS unplanned_absence_rate,
       SUM(s.overtime_hours) AS overtime_hours
FROM shift_attendance s JOIN employee e USING(employee_id)
GROUP BY e.department ORDER BY unplanned_absence_rate DESC;

-- Monthly trend
SELECT substr(shift_date,1,7) AS month, COUNT(*) AS shifts,
       AVG(absence_flag*1.0) AS unplanned_absence_rate,
       SUM(overtime_hours) AS overtime_hours
FROM shift_attendance GROUP BY month ORDER BY month;

-- Site-level pressure
SELECT e.site, COUNT(*) AS shifts, AVG(s.absence_flag*1.0) AS absence_rate,
       SUM(s.overtime_hours) AS overtime_hours
FROM shift_attendance s JOIN employee e USING(employee_id)
GROUP BY e.site ORDER BY absence_rate DESC;

-- Employee exceptions (minimum 30 shifts)
SELECT e.employee_id,e.department,COUNT(*) AS shifts,
       SUM(s.absence_flag)*1.0/COUNT(*) AS absence_rate,
       SUM(s.overtime_hours) AS overtime_hours
FROM shift_attendance s JOIN employee e USING(employee_id)
GROUP BY e.employee_id,e.department HAVING COUNT(*)>=30
ORDER BY absence_rate DESC LIMIT 25;

-- Modeled overtime premium
SELECT e.department, SUM(s.overtime_hours*e.hourly_cost*1.5) AS modeled_overtime_premium
FROM shift_attendance s JOIN employee e USING(employee_id)
GROUP BY e.department ORDER BY modeled_overtime_premium DESC;
