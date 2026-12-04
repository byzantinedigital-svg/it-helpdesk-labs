CREATE INDEX idx_tickets_status ON tickets(status); EXPLAIN QUERY PLAN SELECT * FROM tickets WHERE status='open';
