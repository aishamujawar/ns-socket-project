# System Architecture

## Overview

The Book Worms system follows a client–server architecture using raw TCP sockets for communication. The system is divided into three main components:

1. Flutter Mobile Application (Client)
2. Python Socket Server (Backend)
3. SQLite Database (Storage)

## Architecture Description

### Client (Flutter Mobile Application)

The Flutter application acts as the client. It provides the user interface for interacting with the system and sends requests to the backend server using TCP sockets. User actions such as adding a book, marking a book as read, or requesting book suggestions are converted into text-based commands and sent to the server.

### Server (Python Socket Server)

The Python server listens for incoming socket connections on a fixed port. For each client request, the server:
- Accepts the socket connection
- Receives the request message
- Parses the command using a custom protocol
- Performs the corresponding database operation
- Sends a response back to the client
- Closes the connection

The server remains continuously active to handle multiple client requests sequentially.

### Database (SQLite)

SQLite is used as the backend database to store book records. It provides persistent storage for:
- Book title
- Author
- Reading status
- Rating
- Reading start date
- Reading end date

## Data Flow

1. User performs an action in the Flutter app
2. Flutter app sends a command string to the server via TCP socket
3. Python server receives and parses the command
4. Server executes database operations
5. Server sends a response back to the client
6. Flutter app updates the UI based on the response

## Communication Protocol

The client and server communicate using a custom pipe (`|`) separated protocol. Each request contains a command followed by parameters, ensuring simplicity and clarity in data exchange.

This architecture ensures lightweight communication, clear separation of responsibilities, and effective demonstration of socket programming concepts.