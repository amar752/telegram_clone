import 'dart:io';
import 'package:flutter/material.dart';
import 'chat_detail_screen.dart';

class ChatsScreen extends StatefulWidget {
  final String userName;
  final String userPhone;
  final File? profileImage;

  const ChatsScreen({
    Key? key,
    required this.userName,
    required this.userPhone,
    this.profileImage,
  }) : super(key: key);

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  final List<Map<String, dynamic>> _chats = [
    {
      'name': 'Aarav Kumar',
      'message': 'Let’s catch up tomorrow!',
      'time': '9:30 AM',
      'unread': 2,
    },
    {
      'name': 'Riya Sharma',
      'message': 'Cool! See you soon 😊',
      'time': '8:50 AM',
      'unread': 0,
    },
    {
      'name': 'Tech Group',
      'message': 'New project update is out!',
      'time': 'Yesterday',
      'unread': 5,
    },
    {
      'name': 'Mom ❤️',
      'message': 'Don’t forget to have dinner!',
      'time': 'Yesterday',
      'unread': 0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.userName),
              accountEmail: Text(widget.userPhone),
              currentAccountPicture: CircleAvatar(
                backgroundImage: widget.profileImage != null
                    ? FileImage(widget.profileImage!)
                    : null,
                child: widget.profileImage == null
                    ? const Icon(Icons.person, size: 40, color: Colors.white)
                    : null,
                backgroundColor: Colors.grey[400],
              ),
              decoration: const BoxDecoration(color: Color(0xFF0088CC)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('New Group'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {},
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text(
          "Telegram",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFF0088CC),
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: _chats.length,
        itemBuilder: (context, index) {
          final chat = _chats[index];

          return ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Colors.blue[200],
              child: Text(
                chat['name'][0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              chat['name'],
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            subtitle: Text(
              chat['message'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey[700]),
            ),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  chat['time'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                if (chat['unread'] > 0)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0088CC),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      chat['unread'].toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatDetailScreen(
                    chatName: chat['name'],
                    chatMessages: [], // add messages here later
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF0088CC),
        child: const Icon(Icons.edit),
      ),
    );
  }
}
