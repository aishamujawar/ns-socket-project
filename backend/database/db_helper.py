import sqlite3

DB_NAME = "database/books.db"

def get_connection():
    return sqlite3.connect(DB_NAME)

def init_db():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS books (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            author TEXT,
            status TEXT,
            rating INTEGER,
            start_date TEXT,
            end_date TEXT
        )
    """)
    conn.commit()
    conn.close()

def add_to_read(title, author):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO books (title, author, status) VALUES (?, ?, 'TO_READ')",
        (title, author)
    )
    conn.commit()
    conn.close()

def add_read(title, author, rating, start_date, end_date):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        INSERT INTO books (title, author, status, rating, start_date, end_date)
        VALUES (?, ?, 'READ', ?, ?, ?)
    """, (title, author, rating, start_date, end_date))
    conn.commit()
    conn.close()

def mark_as_read(book_id, rating, start_date, end_date):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        UPDATE books
        SET status='READ', rating=?, start_date=?, end_date=?
        WHERE id=?
    """, (rating, start_date, end_date, book_id))
    conn.commit()
    conn.close()

def delete_book(book_id):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM books WHERE id=?", (book_id,))
    conn.commit()
    conn.close()

def get_books():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        SELECT id, title, author, status, rating, start_date, end_date
        FROM books
    """)
    rows = cursor.fetchall()
    conn.close()
    return rows

def suggest_random_book():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        SELECT title FROM books
        WHERE status='TO_READ'
        ORDER BY RANDOM() LIMIT 1
    """)
    row = cursor.fetchone()
    conn.close()
    return row[0] if row else "No books to suggest"