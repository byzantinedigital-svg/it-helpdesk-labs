PRAGMA foreign_keys=ON;
CREATE TABLE users(id INTEGER PRIMARY KEY, name TEXT NOT NULL, department TEXT NOT NULL);
CREATE TABLE tickets(id INTEGER PRIMARY KEY, user_id INTEGER NOT NULL REFERENCES users(id), status TEXT NOT NULL CHECK(status IN ('open','closed')), minutes INTEGER NOT NULL CHECK(minutes>=0));
INSERT INTO users VALUES (1,'Alex','Finance'),(2,'Sam','IT'),(3,'Jordan','Finance');
INSERT INTO tickets VALUES (1,1,'open',30),(2,2,'closed',15),(3,1,'closed',45),(4,3,'open',20);
