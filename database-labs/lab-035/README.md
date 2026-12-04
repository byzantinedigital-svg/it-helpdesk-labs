# Lab 035: Index and query plan

## Objective
Practice index and query plan on synthetic help desk records.

## Procedure
Initialize a fresh SQLite database using `../setup.sql`, then execute `exercise.sql` in order.

## Reference execution
Automated reference run using SQLite 3.46.1: passed. Final result: `[(3, 0, 0, 'SEARCH tickets USING INDEX idx_tickets_status (status=?)')]`.

## Independent practice
Repeat the procedure, explain the output and record your own observations. Reference results are not evidence of personal execution.
