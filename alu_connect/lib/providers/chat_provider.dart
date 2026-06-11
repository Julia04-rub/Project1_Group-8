import 'package:flutter/material.dart';
import '../models/chat_models.dart';

class ChatProvider extends ChangeNotifier {
  final List<ChatConversation> _conversations;

  ChatProvider() : _conversations = _buildMockData();

  List<ChatConversation> get conversations =>
      List.unmodifiable(_conversations);

  ChatConversation conversationById(String id) =>
      _conversations.firstWhere((c) => c.id == id);

  void sendMessage(String conversationId, String content) {
    final conv = _conversations.firstWhere((c) => c.id == conversationId);
    conv.messages.add(ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: 'me',
      content: content,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }

  void markAsRead(String conversationId) {
    final conv = _conversations.firstWhere((c) => c.id == conversationId);
    if (conv.unreadCount > 0) {
      conv.unreadCount = 0;
      notifyListeners();
    }
  }

  static List<ChatConversation> _buildMockData() {
    final now = DateTime.now();
    return [
      ChatConversation(
        id: '1',
        name: 'Amara N.',
        avatarInitials: 'AN',
        role: 'BSE · Year 2',
        unreadCount: 2,
        messages: [
          ChatMessage(
            id: '1a',
            senderId: 'other',
            content: 'Hey! Are you joining the hackathon on Friday?',
            timestamp: now.subtract(const Duration(days: 1, hours: 3)),
          ),
          ChatMessage(
            id: '1b',
            senderId: 'me',
            content: 'Yes! Already signed up. Have you formed a team yet?',
            timestamp: now.subtract(const Duration(days: 1, hours: 2)),
          ),
          ChatMessage(
            id: '1c',
            senderId: 'other',
            content: 'Not yet — looking for 2 more people. Want to team up?',
            timestamp: now.subtract(const Duration(minutes: 40)),
          ),
          ChatMessage(
            id: '1d',
            senderId: 'other',
            content: 'We could work on the supply chain challenge.',
            timestamp: now.subtract(const Duration(minutes: 38)),
          ),
        ],
      ),
      ChatConversation(
        id: '2',
        name: 'David K.',
        avatarInitials: 'DK',
        role: 'SBM · Year 3',
        unreadCount: 0,
        messages: [
          ChatMessage(
            id: '2a',
            senderId: 'other',
            content: 'Did you see the Andela internship posting on ALU Connect?',
            timestamp: now.subtract(const Duration(hours: 5)),
          ),
          ChatMessage(
            id: '2b',
            senderId: 'me',
            content: 'Yeah I already applied! Deadline is in 2 days.',
            timestamp: now.subtract(const Duration(hours: 4)),
          ),
          ChatMessage(
            id: '2c',
            senderId: 'other',
            content: 'Good luck! Let me know how it goes.',
            timestamp: now.subtract(const Duration(hours: 4)),
          ),
        ],
      ),
      ChatConversation(
        id: '3',
        name: 'Sana O.',
        avatarInitials: 'SO',
        role: 'BSE · Year 1',
        unreadCount: 1,
        messages: [
          ChatMessage(
            id: '3a',
            senderId: 'me',
            content: 'Are you coming to the Data Science bootcamp?',
            timestamp: now.subtract(const Duration(days: 2)),
          ),
          ChatMessage(
            id: '3b',
            senderId: 'other',
            content: 'Definitely! It starts next Monday right?',
            timestamp: now.subtract(const Duration(days: 2)),
          ),
          ChatMessage(
            id: '3c',
            senderId: 'other',
            content: 'Study group meeting moved to 4 PM by the way.',
            timestamp: now.subtract(const Duration(hours: 1)),
          ),
        ],
      ),
      ChatConversation(
        id: '4',
        name: 'Kwame T.',
        avatarInitials: 'KT',
        role: 'ALU Tech Club · Lead',
        unreadCount: 0,
        messages: [
          ChatMessage(
            id: '4a',
            senderId: 'other',
            content: 'Slides from today\'s ML workshop are in the shared drive.',
            timestamp: now.subtract(const Duration(days: 1)),
          ),
          ChatMessage(
            id: '4b',
            senderId: 'me',
            content: 'Thanks Kwame! Really helpful session.',
            timestamp: now.subtract(const Duration(days: 1)),
          ),
        ],
      ),
      ChatConversation(
        id: '5',
        name: 'Fatou B.',
        avatarInitials: 'FB',
        role: 'BSE · Year 2',
        unreadCount: 0,
        messages: [
          ChatMessage(
            id: '5a',
            senderId: 'other',
            content: 'Can you send me your notes from the leadership summit?',
            timestamp: now.subtract(const Duration(days: 3)),
          ),
          ChatMessage(
            id: '5b',
            senderId: 'me',
            content: 'Sure! Give me a minute.',
            timestamp: now.subtract(const Duration(days: 3)),
          ),
          ChatMessage(
            id: '5c',
            senderId: 'me',
            content: 'Sent to your ALU email.',
            timestamp: now.subtract(const Duration(days: 3)),
          ),
        ],
      ),
    ];
  }
}
