import 'package:flutter/material.dart';
import 'chat_detail_screen.dart';

class NewChatScreen extends StatelessWidget {
  const NewChatScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> contacts = const [
    {'name': 'Alice', 'avatar': 'A'},
    {'name': 'Bob', 'avatar': 'B'},
    {'name': 'Charlie', 'avatar': 'C'},
    {'name': 'David', 'avatar': 'D'},
    {'name': 'Emma', 'avatar': 'E'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Contact'),
        backgroundColor: const Color(0xFF0088CC),
      ),
      body: ListView.separated(
        itemCount: contacts.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final name = contact['name'] ?? 'Unknown';
          final avatar = contact['avatar'] ?? '?';

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[200],
              child: Text(
                avatar,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(name),
            onTap: () {
              // Start a new chat with this contact
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailScreen(
                    chatName: name,
                    chatMessages: [], // start empty
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
