import 'package:flutter/material.dart';

class Contact {
  final String name;
  final String username;
  final String avatarUrl;
  final bool isOnline;

  Contact({
    required this.name,
    required this.username,
    required this.avatarUrl,
    this.isOnline = false,
  });
}

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Contact> contacts = [
      Contact(
        name: 'Anna Smith',
        username: '@annasmith',
        avatarUrl: 'A',
        isOnline: true,
      ),
      Contact(name: 'Best Friend', username: '@bestie', avatarUrl: 'B'),
      Contact(name: 'Design Team', username: '@design_team', avatarUrl: 'D'),
      Contact(
        name: 'John Doe',
        username: '@johndoe',
        avatarUrl: 'J',
        isOnline: true,
      ),
      Contact(name: 'Mom', username: '@mom', avatarUrl: 'M', isOnline: true),
      Contact(name: 'Sarah Wilson', username: '@sarahw', avatarUrl: 'S'),
      Contact(
        name: 'Work Projects',
        username: '@work_projects',
        avatarUrl: 'W',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              const PopupMenuItem(child: Text('Invite Friends')),
              const PopupMenuItem(child: Text('Help')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: Column(
              children: [
                _buildActionTile(Icons.person_add, 'Invite Friends', () {}),
                _buildActionTile(Icons.group_add, 'New Group', () {}),
                _buildActionTile(Icons.lock, 'New Secret Chat', () {}),
                _buildActionTile(Icons.campaign, 'New Channel', () {}),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: const Color(0xFFF5F5F5),
            alignment: Alignment.centerLeft,
            child: Text(
              'Sorted by last seen',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return ContactListItem(contact: contact);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF0088CC),
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
    );
  }

  Widget _buildActionTile(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF0088CC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactListItem extends StatelessWidget {
  final Contact contact;

  const ContactListItem({Key? key, required this.contact}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: _getAvatarColor(contact.name),
                  child: Text(
                    contact.avatarUrl,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (contact.isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4CAF50),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    contact.isOnline ? 'online' : contact.username,
                    style: TextStyle(
                      fontSize: 14,
                      color: contact.isOnline
                          ? const Color(0xFF0088CC)
                          : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getAvatarColor(String name) {
    final colors = [
      const Color(0xFFE17076),
      const Color(0xFF7C6CBE),
      const Color(0xFF6EC9CB),
      const Color(0xFF65AADD),
      const Color(0xFFA695E7),
      const Color(0xFFEE7AAE),
    ];
    return colors[name.hashCode % colors.length];
  }
}
