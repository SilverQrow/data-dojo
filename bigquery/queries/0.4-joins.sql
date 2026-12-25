-- Quest 0.4: JOINs (fake tables, no real data)

-- Build (a): every ticket with its owner's name, including missing owners
WITH tickets AS (
  SELECT 1 AS ticket_id, 'FIX chiller'
  AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 10 UNION ALL
  SELECT 4, 'Testing', 12      
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben' UNION ALL
  SELECT 13, 'Dan'
)
SELECT t.title,  m.name AS owner
FROM tickets AS t
LEFT JOIN members AS m
  ON t.owner_id = m.member_id;

-- Build (b): tickets per owner. Ava 3, Ben 1, Dan 0
WITH tickets AS (
  SELECT 1 AS ticket_id, 'FIX chiller'
  AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 10 UNION ALL
  SELECT 4, 'Testing', 12 UNION ALL
  SELECT 5, 'Check UPS', 10     
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben' UNION ALL
  SELECT 13, 'Dan'
)
SELECT COUNT(DISTINCT t.ticket_id),  m.name AS owner
FROM members as m
LEFT JOIN tickets as t
  ON t.owner_id = m.member_id
  GROUP BY m.name;

-- Build (c): ticket title and team name through the bridge table.
-- Ticket 2 has no participant row on purpose, so its team is NULL.
WITH tickets AS (
  SELECT 1 AS ticket_id, 'FIX chiller'
  AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 12 UNION ALL
  SELECT 4, 'Testing', 13      
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben' UNION ALL
  SELECT 12, 'Brian' UNION ALL
  SELECT 13, 'Dan'
),
teams AS (
  SELECT 1 AS team_id, 'Engineers' AS team_name UNION ALL
  SELECT 2, 'Testers'
),
participants AS (
  SELECT 1 AS ticket_id, 1 AS team_id UNION ALL
  SELECT 3, 1 UNION ALL
  SELECT 4, 2
)
SELECT t.title AS ticket_title, tm.team_name AS team_name
FROM tickets AS t
LEFT JOIN participants AS p
  ON t.ticket_id = p.ticket_id 
LEFT JOIN teams AS tm
  ON p.team_id = tm.team_id;
