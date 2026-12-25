-- Quest 0.5: same ticket, two shapes (fake data)
-- One row = one task on a ticket. Result: 2 tasks, 1 ticket.
WITH tasks AS (
  SELECT 'PM-00042' AS ticket_number, 'Chiller 1' AS element_name, 'COMPLETED' AS task_status UNION ALL
  SELECT 'PM-00042', 'UPS A', 'IN_PROGRESS'
)
SELECT COUNT(*) AS task_count, COUNT(DISTINCT ticket_number) AS ticket_count
FROM tasks;

-- Adding WHERE task_status = 'IN_PROGRESS' gives 1 and 1.
-- With 'IN PROGRESS' (space) in the data it gave 0 and 0, with no error.
