SELECT u.name,t.id,t.minutes FROM tickets t JOIN users u ON u.id=t.user_id WHERE t.status='open' ORDER BY t.id;
