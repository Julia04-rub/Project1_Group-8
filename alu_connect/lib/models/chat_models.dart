class ChatMessage {
  final String id;
  final String senderId; // 'me' for the current user
  final String content;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp,
  });
}

class ChatConversation {
  final String id;
  final String name;
  final String avatarInitials;
  final String role;
  final List<ChatMessage> messages;
  int unreadCount;

  ChatConversation({
    required this.id,
    required this.name,
    required this.avatarInitials,
    required this.role,
    List<ChatMessage>? messages,
    this.unreadCount = 0,
  }) : messages = messages ?? [];

  ChatMessage? get lastMessage =>
      messages.isNotEmpty ? messages.last : null;
}
