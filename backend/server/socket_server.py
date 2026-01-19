import socket
from database.db_helper import *
from server.protocol import parse_request

init_db()

HOST = ""
PORT = 6000

server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server_socket.bind((HOST, PORT))
server_socket.listen(5)

print("Server running on port", PORT)

while True:
    client, addr = server_socket.accept()

    try:
        data = client.recv(4096).decode()
        command, params = parse_request(data)

        if command == "ADD_TO_READ":
            add_to_read(params[0], params[1])
            response = "Added to To-Read"

        elif command == "ADD_READ":
            add_read(params[0], params[1], int(params[2]), params[3], params[4])
            response = "Added to Read"

        elif command == "MARK_READ":
            mark_as_read(int(params[0]), int(params[1]), params[2], params[3])
            response = "Marked as Read"

        elif command == "DELETE":
            delete_book(int(params[0]))
            response = "Deleted"

        elif command == "GET_BOOKS":
            books = get_books()
            response = "\n".join(
                [f"{b[0]}|{b[1]}|{b[2]}|{b[3]}|{b[4]}|{b[5]}|{b[6]}" for b in books]
            )

        elif command == "SUGGEST":
            response = suggest_random_book()

        else:
            response = "Invalid Command"

        client.send(response.encode())

    except Exception as e:
        client.send(f"Error: {e}".encode())

    finally:
        client.close()