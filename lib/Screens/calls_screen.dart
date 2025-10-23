import 'package:flutter/material.dart';

class CallEntry {
  final String name;
  final String avatarUrl;
  final String time;
  final bool isIncoming;
  final bool isMissed;
  final bool isVideo;

  CallEntry({
    required this.name,
    required this.avatarUrl,
    required this.time,
    required this.isIncoming,
    this.isMissed = false,
    this.isVideo = false,
  });
}

class CallsScreen extends StatelessWidget {
  const CallsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<CallEntry> calls = [
      CallEntry(
        name: 'John Doe',
        avatarUrl: 'J',
        time: 'Today, 10:30 AM',
        isIncoming: true,
        isVideo: true,
      ),
      CallEntry(
        name: 'Anna Smith',
        avatarUrl: 'A',
        time: 'Yesterday, 8:15 PM',
        isIncoming: false,
      ),
      CallEntry(
        name: 'Mom ❤️',
        avatarUrl: 'M',
        time: 'Yesterday, 5:20 PM',
        isIncoming: true,
        isMissed: true,
      ),
      CallEntry(
        name: 'Design Team',
        avatarUrl: 'D',
        time: '2 days ago',
        isIncoming: false,
        isVideo: true,
      ),
      CallEntry(
        name: 'Work Projects',
        avatarUrl: 'W',
        time: '3 days ago',
        isIncoming: true,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Calls'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              const PopupMenuItem(child: Text('Settings')),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: calls.length,
        itemBuilder: (context, index) {
          final call = calls[index];
          return CallListItem(call: call);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF0088CC),
        child: const Icon(Icons.add_call, color: Colors.white),
      ),
    );
  }
}

class CallListItem extends StatelessWidget {
  final CallEntry call;

  const CallListItem({Key? key, required this.call}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: _getAvatarColor(call.name),
              child: Text(
                call.avatarUrl,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    call.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        call.isIncoming ? Icons.call_received : Icons.call_made,
                        size: 14,
                        color: call.isMissed ? Colors.red : Colors.green,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        call.time,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                call.isVideo ? Icons.videocam : Icons.call,
                color: const Color(0xFF0088CC),
              ),
              onPressed: () {},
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
