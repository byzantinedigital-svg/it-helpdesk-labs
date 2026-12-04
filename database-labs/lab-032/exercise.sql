SELECT u.department,COUNT(*),SUM(t.minutes) FROM tickets t JOIN users u ON u.id=t.user_id GROUP BY u.department ORDER BY u.department;
