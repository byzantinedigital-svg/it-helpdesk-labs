BEGIN; UPDATE tickets SET status='closed' WHERE id=1; ROLLBACK; SELECT status FROM tickets WHERE id=1;
