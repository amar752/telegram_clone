import 'package:flutter/material.dart';
import 'package:telegram_clone/Screens/bottomnav/chatlist/chatlist.dart';
import 'package:telegram_clone/Screens/bottomnav/newchatscreen.dart';

class Chatlistscreen extends StatelessWidget {
  const Chatlistscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'John Doe',
        'message': 'Hey, how are you?',
        'time': '10:30 AM',
        'unread': 2,
      },
      {
        'name': 'Jane Smith',
        'message': 'See you tomorrow!',
        'time': '9:15 AM',
        'unread': 0,
      },
      {
        'name': 'Team Group',
        'message': 'Meeting at 3 PM',
        'time': 'Yesterday',
        'unread': 5,
      },
      {
        'name': 'Bob Wilson',
        'message': 'Thanks for your help',
        'time': 'Yesterday',
        'unread': 0,
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Telegram'),
        actions: [IconButton(icon: Icon(Icons.search), onPressed: () {})],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFF0088CC),
              child: Text(
                chat['name'][0],
                style: TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              chat['name'],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              chat['message'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat['time'],
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                if (chat['unread'] > 0) ...[
                  SizedBox(height: 5),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color(0xFF0088CC),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      chat['unread'].toString(),
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Chatlist(chatName: chat['name']),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Newchatscreen()),
          );
        },
        backgroundColor: Color(0xFF0088CC),
        child: Icon(Icons.edit, color: Colors.white),
      ),
    );
  }
}
