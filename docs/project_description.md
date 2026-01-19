# Project Description

Book Worms is a mobile-based reading tracker application developed using a client–server architecture based on raw socket programming.

The project consists of a Flutter mobile application that communicates with a Python-based socket server over TCP. The backend server manages all data-related operations using an SQLite database, while the frontend provides an interactive and user-friendly interface for managing reading activities.

The primary goal of the project is to demonstrate the practical implementation of socket-based communication between a mobile client and a backend server, without relying on HTTP or web frameworks. A custom text-based protocol is used to exchange commands and responses between the client and server.

The application allows users to:
- Maintain a list of books they plan to read
- Track books they have completed reading
- Store ratings and reading dates
- Move books from “To Read” to “Read”
- Delete books from the system
- Receive a random book suggestion from the To-Read list

This project integrates concepts from networking, database management, and mobile application development, making it suitable for academic evaluation in a Network Sockets course.