Got it — **clean, professional README, no emojis, proper Markdown, examiner-safe, GitHub-ready**.
Below is a **complete Flutter app README** you can copy-paste as:

```
mobile_app/README.md
```

(or `book_worms_app/README.md`, depending on your structure)

---

# Book Worms — Flutter Mobile Application

## Overview

**Book Worms** is a Flutter-based mobile application designed to help users track their reading in a calm, organized, and visually pleasing way.
The app allows users to maintain *To-Read* and *Read* shelves, record ratings and reading dates, and receive random book suggestions from their to-read list.

The application communicates with a **Python socket-based backend server** using raw TCP sockets and a custom text-based protocol.

---

## Features

### Home Dashboard

* Acts as the main landing page of the app
* Displays the app name and purpose
* Provides quick navigation to all major features

### To-Read Shelf

* Displays all books marked as *To-Read*
* Allows:

  * Deleting books
  * Marking books as *Read*
* Includes a **random book suggestion wheel**

### Read Shelf

* Displays all completed books
* Shows:

  * Rating
  * Reading start date
  * Reading end date
* Allows deleting completed books

### Add Book

* Add books to either:

  * *To-Read* shelf (title and author only)
  * *Read* shelf (title, author, rating, start date, end date)
* Includes:

  * Star-based rating input
  * Calendar date pickers
* Validates all required fields

### Book Suggestion

* Interactive spinning wheel
* Randomly suggests a book from the *To-Read* shelf
* Handles edge cases (empty list, single book)

---

## Technologies Used

* **Flutter**
* **Dart**
* **Material UI**
* **Raw TCP sockets**
* **Custom client–server protocol**
* **Android Emulator**

---

## Application Architecture

The app follows a clean separation of concerns:

* **UI Layer**

  * Pages (Home, To-Read, Read, Add Book)
  * Reusable widgets (BookCard, SuggestionWheel)
* **Service Layer**

  * SocketService handles all backend communication
* **Theme Layer**

  * Centralized app colors and styles via `AppTheme`

---

## Navigation Structure

The app uses a **Bottom Navigation Bar** with four sections:

1. Home
2. To-Read
3. Read
4. Add Book

Navigation is state-driven and consistent across all screens.

---

## Backend Communication

The Flutter app communicates with the backend using **raw TCP sockets**.

### Connection Details

* Server IP: `127.0.0.1`
* Server Port: `6000`
* Communication format: Pipe (`|`) separated text commands

### Example Commands

```
ADD_TO_READ|title|author
ADD_READ|title|author|rating|start_date|end_date
MARK_READ|book_id|rating|start_date|end_date
DELETE|book_id
GET_BOOKS
SUGGEST
```

All responses are parsed and rendered dynamically in the UI.

---

## Project Structure

```
lib/
│
├── pages/
│   ├── home_page.dart
│   ├── to_read_page.dart
│   ├── read_page.dart
│   └── add_book_page.dart
│
├── widgets/
│   ├── book_card.dart
│   └── suggestion_wheel_dialog.dart
│
├── socket_service.dart
├── theme.dart
└── main.dart
```

---

## How to Run the App

1. Ensure the backend socket server is running on port `6000`
2. Open the Flutter project directory
3. Get dependencies:

```bash
flutter pub get
```

4. Run the app on an Android emulator:

```bash
flutter run
```

---

## Key Highlights

* Socket-based communication without HTTP
* Real-time updates after database actions
* Custom UI components
* Date-aware reading tracking
* Clean, maintainable Flutter codebase

---

## Notes

* The app is designed for educational and academic use
* The backend must be running before launching the app
* Best tested on Android Emulator

---