import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../core/config/app_config.dart';

class WsClient {
  WebSocketChannel? _ch;

  void connect({required String token, required void Function(Map<String, dynamic>) onMessage}) {
    _ch = WebSocketChannel.connect(Uri.parse('${AppConfig.wsUrl}?token=$token'));
    _ch!.stream.listen((event) {
      try {
        final map = jsonDecode(event as String) as Map<String, dynamic>;
        onMessage(map);
      } catch (_) {}
    });
  }

  void send(Map<String, dynamic> msg) {
    final ch = _ch;
    if (ch == null) return;
    ch.sink.add(jsonEncode(msg));
  }

  void close() => _ch?.sink.close();
}
