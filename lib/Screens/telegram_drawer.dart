import 'dart:io';
import 'package:flutter/material.dart';

class TelegramDrawer extends StatelessWidget {
  final String userName;
  final String userPhone;
  final File? profileImage;

  const TelegramDrawer({
    Key? key,
    required this.userName,
    required this.userPhone,
    this.profileImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF0088CC)),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: profileImage != null
                  ? FileImage(profileImage!)
                  : null,
              child: profileImage == null
                  ? const Icon(Icons.person, size: 50, color: Color(0xFF0088CC))
                  : null,
            ),
            accountName: Text(
              userName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(
              userPhone,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ),

          // Drawer options list
          Expanded(
            child: ListView(
              children: const [
                ListTile(leading: Icon(Icons.group), title: Text('New Group')),
                ListTile(
                  leading: Icon(Icons.lock),
                  title: Text('New Secret Chat'),
                ),
                ListTile(
                  leading: Icon(Icons.campaign),
                  title: Text('New Channel'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.contacts),
                  title: Text('Contacts'),
                ),
                ListTile(leading: Icon(Icons.phone), title: Text('Calls')),
                ListTile(
                  leading: Icon(Icons.bookmark),
                  title: Text('Saved Messages'),
                ),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text('Settings'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.person_add),
                  title: Text('Invite Friends'),
                ),
                ListTile(
                  leading: Icon(Icons.help_outline),
                  title: Text('Telegram FAQ'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
