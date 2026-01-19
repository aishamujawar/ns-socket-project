# Book Worms — Network Sockets Project

## Overview

**Book Worms** is a mobile-based reading tracker application developed as part of a Network Sockets (NS) project.

The system demonstrates **client–server communication using raw TCP sockets**, where:
- A **Flutter mobile application** acts as the client
- A **Python socket server** acts as the backend
- An **SQLite database** is used for persistent storage

The project avoids HTTP and web frameworks to focus on **low-level socket communication**, protocol design, and state management.

---

## Project Structure

```

ns_sockets_project/
│
├── docs/          # Project documentation and theory
├── backend/       # Python socket server + SQLite database
├── mobile_app/    # Flutter mobile application
└── README.md      # Project overview

```

---

## Technologies Used

- Flutter (Dart)
- Python 3
- TCP Socket Programming
- SQLite
- Android Emulator

---

## How the System Works

1. The Flutter app sends commands using a custom text-based protocol
2. The Python socket server listens on a TCP port
3. The server processes requests and updates the database
4. Responses are sent back to the client over the same socket connection

---

## Documentation

Detailed documentation is available in the `docs/` folder:

- `project_description.md` – Overall project explanation
- `aim_objectives.md` – Aim and objectives of the project
- `objectives.md` – Functional and technical goals
- `system_architecture.md` – System design and data flow

---

## Running the Project

1. Start the backend socket server  
2. Run the Flutter app on an Android emulator  
3. Ensure both use the same port for communication

Refer to individual README files in:
- `backend/README.md`
- `mobile_app/README.md`

---

## Purpose

This project is developed for educational purposes to demonstrate:
- Socket programming concepts
- Client–server architecture
- Mobile-to-backend communication
- Persistent data handling

```

