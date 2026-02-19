import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/core_providers.dart';
import '../../realtime/ws_client.dart';

class ChatThreadScreen extends ConsumerStatefulWidget {
  final String threadId;
  final String peerName;
  const ChatThreadScreen({super.key, required this.threadId, required this.peerName});

  @override
  ConsumerState<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends ConsumerState<ChatThreadScreen> {
  final _msg = TextEditingController();
  final List<String> _msgs = [];
  final WsClient _ws = WsClient();

  @override
  void initState() { super.initState(); _connect(); }

  Future<void> _connect() async {
    final token = await ref.read(tokenStoreProvider).read() ?? '';
    _ws.connect(token: token, onMessage: (m) {
      if (m['type'] == 'chat_message' && m['threadId'] == widget.threadId) {
        setState(() => _msgs.add('${m['from']}: ${m['text']}'));
      }
    });
    _ws.send({'type': 'chat_join', 'threadId': widget.threadId});
  }

  @override
  void dispose() { _msg.dispose(); _ws.close(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat • ${widget.peerName}')),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _msgs.length,
            itemBuilder: (_, i) => Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Text(_msgs[i])),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(child: TextField(controller: _msg, decoration: const InputDecoration(hintText: 'Type message'))),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: () {
                final t = _msg.text.trim();
                if (t.isEmpty) return;
                _ws.send({'type': 'chat_send', 'threadId': widget.threadId, 'text': t});
                _msg.clear();
              },
              child: const Text('Send'),
            )
          ]),
        )
      ]),
    );
  }
}
