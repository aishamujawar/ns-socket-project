# Book Worms — Backend

### Python Socket Server with SQLite Database

---

## Overview

The *Book Worms* backend is a **Python-based socket server** integrated with an **SQLite database**.
It handles all data-related operations for the Book Worms mobile application, including:

* Adding books to reading shelves
* Updating reading status
* Storing ratings and reading dates
* Deleting books
* Retrieving stored records
* Suggesting a random book from the *To-Read* shelf

The backend communicates with the Flutter mobile application using **raw TCP sockets** and a **custom text-based protocol**, without relying on HTTP or web frameworks. This ensures lightweight, fast, and persistent client–server communication.

---

## Technologies Used

* **Python 3**
* **Socket Programming** (`socket` module)
* **SQLite** (`sqlite3`)
* **Custom application-level protocol**

---

## Project Structure

```
backend/
│
├── database/
│   ├── db_helper.py      # Database initialization and queries
│   └── books.db          # SQLite database file
│
├── server/
│   ├── socket_server.py  # Main TCP socket server
│   └── protocol.py       # Request parsing logic
│
└── README.md             # Backend documentation
```

---

## Database Design

The backend uses an SQLite database (`books.db`) with a single table:

### `books` Table

| Column Name  | Type    | Description                          |
| ------------ | ------- | ------------------------------------ |
| `id`         | INTEGER | Primary key (auto-increment)         |
| `title`      | TEXT    | Book title                           |
| `author`     | TEXT    | Book author                          |
| `status`     | TEXT    | Reading status (`TO_READ` or `READ`) |
| `rating`     | INTEGER | User rating (1–5), optional          |
| `start_date` | TEXT    | Date when reading started            |
| `end_date`   | TEXT    | Date when reading finished           |

The database is automatically initialized when the server starts.

---

## Socket Communication Protocol

The server uses a **custom pipe (`|`) separated protocol**.
Each client request is sent as a single string over a TCP socket.

### Supported Commands

#### Add a book to *To-Read*

```
ADD_TO_READ|title|author
```

#### Add a book directly to *Read*

```
ADD_READ|title|author|rating|start_date|end_date
```

#### Mark an existing book as *Read*

```
MARK_READ|book_id|rating|start_date|end_date
```

#### Delete a book

```
DELETE|book_id
```

#### Retrieve all books

```
GET_BOOKS
```

**Response format:**

```
id|title|author|status|rating|start_date|end_date
```

(one book per line)

#### Suggest a random book from *To-Read*

```
SUGGEST
```

---

## Server Workflow

1. The socket server listens on port **6000**
2. A client connects and sends a command
3. The server:

   * Parses the request
   * Executes the corresponding database operation
   * Sends a response back to the client
4. The connection is closed after the response is sent

This design keeps the server **stateless per request**, simple, and efficient.

---

## How to Run the Backend

1. Navigate to the backend directory:

   ```bash
   cd backend
   ```

2. Start the socket server:

   ```bash
   python3 -m server.socket_server
   ```

3. The server will start listening on:

   ```
   Port 6000
   ```

---

## Key Features

* Raw TCP socket communication
* Persistent SQLite database storage
* Clear separation of concerns:

  * Database logic
  * Protocol parsing
  * Networking
* Supports full CRUD operations
* Designed for mobile client interaction
* Lightweight and efficient architecture

---