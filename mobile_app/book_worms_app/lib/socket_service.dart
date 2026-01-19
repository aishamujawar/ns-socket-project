import 'dart:io';
import 'dart:convert';

class SocketService {
  static const String serverIp = "127.0.0.1"; // Android emulator
  static const int serverPort = 6000;

  static Future<String> sendMessage(String message) async {
    Socket socket = await Socket.connect(serverIp, serverPort);

    socket.write(message);
    await socket.flush();

    // FIXED: compatible with latest Flutter/Dart
    String response = await socket
        .map((data) => utf8.decode(data))
        .join();

    socket.destroy();
    return response;
  }
}