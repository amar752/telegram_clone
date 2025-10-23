class Chat {
  final String name;
  final String avatarUrl;
  final List<Map<String, dynamic>> messages; // list of messages

  Chat({required this.name, required this.avatarUrl, required this.messages});
}
