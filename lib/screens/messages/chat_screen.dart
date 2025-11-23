import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  final String conversationId;
  final String recipientId;
  final String recipientName;

  const ChatScreen({
    Key? key,
    required this.conversationId,
    required this.recipientId,
    required this.recipientName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipientName)),
      body: const Center(child: Text('Chat en tiempo real')),
    );
  }
}
