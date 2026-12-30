import sqlite3, sys, os
if not os.path.exists(sys.argv[1]):
    c=sqlite3.connect(sys.argv[1])
    c.executescript('''CREATE TABLE base (id INTEGER PRIMARY KEY, value TEXT NOT NULL UNIQUE);
CREATE TABLE surface (id INTEGER PRIMARY KEY, value TEXT NOT NULL UNIQUE, base_id INTEGER NOT NULL, notes TEXT);
CREATE TABLE variant (id INTEGER PRIMARY KEY, value TEXT NOT NULL UNIQUE);
CREATE TABLE surface_variant (surface_id INTEGER NOT NULL, variant_id INTEGER NOT NULL, PRIMARY KEY(surface_id,variant_id));''')
    c.close()
print('lexical ok')
