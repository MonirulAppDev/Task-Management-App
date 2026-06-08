import sqlite3
import os

db_path = 'assets/db/demo.db'

# Ensure directory exists
os.makedirs(os.path.dirname(db_path), exist_ok=True)

# Connect (creates file if not exists)
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

# Create users table
cursor.execute('''
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    full_name TEXT
)
''')

# Insert test user
try:
    cursor.execute('''
    INSERT INTO users (username, password, full_name)
    VALUES (?, ?, ?)
    ''', ('test', 'password', 'Test User'))
    conn.commit()
    print("Database created and test user added successfully.")
except sqlite3.IntegrityError:
    print("User already exists.")

conn.close()
