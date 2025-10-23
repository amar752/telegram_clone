import 'package:flutter/material.dart';

class ChatDetailScreen extends StatefulWidget {
  final String chatName;

  const ChatDetailScreen({
    Key? key,
    required this.chatName,
    required List chatMessages,
  }) : super(key: key);

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();

  late List<Map<String, dynamic>> messages;

  @override
  void initState() {
    super.initState();
    messages = _getChatMessages(widget.chatName);
  }

  // 🗨️ Sample messages for each contact/group
  List<Map<String, dynamic>> _getChatMessages(String name) {
    switch (name) {
      case 'Aarav Kumar':
        return [
          {'text': 'Hey Aarav, how’s your day going?', 'isMe': true},
          {'text': 'Pretty good! Working on the app update.', 'isMe': false},
          {'text': 'Nice! Let’s catch up tomorrow.', 'isMe': false},
        ];

      case 'Riya Sharma':
        return [
          {'text': 'Riya, did you see the photos?', 'isMe': true},
          {'text': 'Yes! They look awesome 😍', 'isMe': false},
          {'text': 'Cool! See you soon 😊', 'isMe': false},
        ];

      case 'Tech Group':
        return [
          {'text': 'Hey team, project update time!', 'isMe': true},
          {'text': 'UI changes pushed to GitHub ✅', 'isMe': false},
          {'text': 'API integration done as well.', 'isMe': false},
          {'text': 'Awesome! Let’s ship this!', 'isMe': true},
        ];

      case 'Mom ❤️':
        return [
          {'text': 'Mom, I’ll be home late tonight.', 'isMe': true},
          {'text': 'Okay beta, don’t forget to eat!', 'isMe': false},
          {'text': 'Got it 😄', 'isMe': true},
        ];

      case 'Office Team':
        return [
          {'text': 'Meeting at 10 AM confirmed.', 'isMe': false},
          {'text': 'Perfect, I’ll join early.', 'isMe': true},
          {'text': 'Don’t forget to check the slides.', 'isMe': false},
        ];

      case 'Rohan Mehta':
        return [
          {'text': 'Bro send me that PDF pls!', 'isMe': false},
          {'text': 'Sent! Check your mail.', 'isMe': true},
          {'text': 'Got it, thanks bro 💪', 'isMe': false},
        ];

      case 'Priya Singh':
        return [
          {'text': 'Haha that was funny 😂', 'isMe': false},
          {'text': 'Told you it would be!', 'isMe': true},
        ];

      case 'Best Friends 👯':
        return [
          {'text': 'Movie night this weekend?', 'isMe': false},
          {'text': 'I’m in! Let’s decide the place.', 'isMe': true},
          {'text': 'PVR maybe? 🍿', 'isMe': false},
        ];

      case 'Dad':
        return [
          {'text': 'Call me when you’re free.', 'isMe': false},
          {'text': 'Sure dad, I’ll call after work.', 'isMe': true},
        ];

      case 'Delivery Updates':
        return [
          {'text': 'Your package has been shipped.', 'isMe': false},
          {'text': 'Great, looking forward to it!', 'isMe': true},
        ];

      default:
        return [
          {'text': 'This is a new chat.', 'isMe': false},
        ];
    }
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      messages.add({'text': _messageController.text.trim(), 'isMe': true});
      _messageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.chatName),
        backgroundColor: const Color(0xFF0088CC),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return Align(
                  alignment: msg['isMe']
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: msg['isMe']
                          ? const Color(0xFF0088CC)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: msg['isMe']
                            ? const Radius.circular(12)
                            : const Radius.circular(0),
                        bottomRight: msg['isMe']
                            ? const Radius.circular(0)
                            : const Radius.circular(12),
                      ),
                    ),
                    child: Text(
                      msg['text'],
                      style: TextStyle(
                        color: msg['isMe'] ? Colors.white : Colors.black87,
                        fontSize: 15,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Message input field
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            color: Colors.grey[100],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: "Message...",
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF0088CC)),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
