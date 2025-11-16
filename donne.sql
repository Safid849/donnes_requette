SELECT 
    id, first_name, 
    last_name 
FROM Employee 
WHERE team_id IS NULL;

SELECT 
    employee.id, 
    first_name, 
    last_name 
FROM employee 
LEFT JOIN leave ON leave.employee_id = employee.id 
WHERE leave.id IS NULL;

SELECT 
    leave.id, 
    leave.start_date,
    leave.end_date,
    employee.first_name,
    employee.last_name,
    team.name
FROM leave
JOIN employee ON employee.id = leave.employee_id
LEFT JOIN team ON team.id = employee.team_id;

SELECT 
    contract_type,
    COUNT(*)
FROM employee
GROUP BY contract_type;

SELECT COUNT(DISTINCT employee_id)
FROM leave
WHERE start_date <= CURRENT_DATE
  AND end_date >= CURRENT_DATE;

SELECT 
    employee.id,
    employee.first_name,
    employee.last_name,
    team.name
FROM employee 
JOIN leave ON leave.employee_id = employee.id
LEFT JOIN team ON team.id = employee.team_id
WHERE leave.start_date <= CURRENT_DATE
  AND leave.end_date >= CURRENT_DATE;