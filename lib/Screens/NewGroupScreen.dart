import 'package:flutter/material.dart';
import 'chat_detail_screen.dart';

class NewGroupScreen extends StatefulWidget {
  const NewGroupScreen({Key? key}) : super(key: key);

  @override
  State<NewGroupScreen> createState() => _NewGroupScreenState();
}

class _NewGroupScreenState extends State<NewGroupScreen> {
  final List<Map<String, String>> contacts = [
    {'name': 'Alice', 'avatar': 'A'},
    {'name': 'Bob', 'avatar': 'B'},
    {'name': 'Charlie', 'avatar': 'C'},
    {'name': 'David', 'avatar': 'D'},
    {'name': 'Emma', 'avatar': 'E'},
  ];

  final Set<int> selectedContacts = {};

  void _createGroup() {
    if (selectedContacts.isEmpty) return;
    final groupName = 'New Group';
    final members = selectedContacts
        .map((i) => contacts[i]['name'] ?? '?')
        .toList();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ChatDetailScreen(
          chatName: '$groupName (${members.join(", ")})',
          chatMessages: [],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Group'),
        backgroundColor: const Color(0xFF0088CC),
        actions: [
          TextButton(
            onPressed: _createGroup,
            child: const Text('Create', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final name = contact['name'] ?? '?';
          final avatar = contact['avatar'] ?? '?';
          final isSelected = selectedContacts.contains(index);

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[200],
              child: Text(avatar, style: const TextStyle(color: Colors.white)),
            ),
            title: Text(name),
            trailing: isSelected
                ? const Icon(Icons.check_circle, color: Color(0xFF0088CC))
                : null,
            onTap: () {
              setState(() {
                isSelected
                    ? selectedContacts.remove(index)
                    : selectedContacts.add(index);
              });
            },
          );
        },
      ),
    );
  }
}
