import sqlite3, pathlib, tempfile
root=pathlib.Path(__file__).parent
setup=(root/'setup.sql').read_text()
with sqlite3.connect(':memory:') as c:
    c.executescript(setup)
    for stmt in (root/'lab-031'/'exercise.sql').read_text().split(';'):
        if stmt.strip(): rows=c.execute(stmt).fetchall()
    assert rows == [('Alex', 1, 30), ('Jordan', 4, 20)]
    print('Lab 031: PASS', rows)
with sqlite3.connect(':memory:') as c:
    c.executescript(setup)
    for stmt in (root/'lab-032'/'exercise.sql').read_text().split(';'):
        if stmt.strip(): rows=c.execute(stmt).fetchall()
    assert rows == [('Finance', 3, 95), ('IT', 1, 15)]
    print('Lab 032: PASS', rows)
with sqlite3.connect(':memory:') as c:
    c.executescript(setup)
    for stmt in (root/'lab-033'/'exercise.sql').read_text().split(';'):
        if stmt.strip(): rows=c.execute(stmt).fetchall()
    assert rows == []
    try:
        c.execute("INSERT INTO tickets VALUES (99,999,'open',1)")
    except sqlite3.IntegrityError:
        pass
    else:
        raise AssertionError('invalid foreign key accepted')
    print('Lab 033: PASS', rows)
with sqlite3.connect(':memory:') as c:
    c.executescript(setup)
    for stmt in (root/'lab-034'/'exercise.sql').read_text().split(';'):
        if stmt.strip(): rows=c.execute(stmt).fetchall()
    assert rows == [('open',)]
    print('Lab 034: PASS', rows)
with sqlite3.connect(':memory:') as c:
    c.executescript(setup)
    for stmt in (root/'lab-035'/'exercise.sql').read_text().split(';'):
        if stmt.strip(): rows=c.execute(stmt).fetchall()
    assert any('idx_tickets_status' in str(r) for r in rows)
    print('Lab 035: PASS', rows)
with sqlite3.connect(':memory:') as c:
    c.executescript(setup)
    for stmt in (root/'lab-036'/'exercise.sql').read_text().split(';'):
        if stmt.strip(): rows=c.execute(stmt).fetchall()
    assert rows == [(1, 3)]
    print('Lab 036: PASS', rows)
with tempfile.TemporaryDirectory() as tmp:
    source=sqlite3.connect(':memory:'); source.executescript(setup)
    backup=sqlite3.connect(pathlib.Path(tmp)/'backup.db'); source.backup(backup)
    source.execute('DELETE FROM tickets'); source.commit()
    backup.backup(source)
    assert source.execute('SELECT COUNT(*) FROM tickets').fetchone()==(4,)
    assert source.execute('PRAGMA integrity_check').fetchone()==('ok',)
    backup.close(); source.close()
    print('Lab 037: PASS, four records restored; integrity ok')
