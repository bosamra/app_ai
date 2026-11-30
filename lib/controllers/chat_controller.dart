import 'package:flutter/material.dart';

import '../models/message.dart';

class ChatController extends ChangeNotifier {
  final List<Message> messages = [];

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    messages.add(Message(text: text.trim(), isUser: true));
    notifyListeners();

    messages.add(
      Message(
        text: 'AI helps computers learn from examples and solve problems.',
        isUser: false,
      ),
    );
    notifyListeners();
  }
}
