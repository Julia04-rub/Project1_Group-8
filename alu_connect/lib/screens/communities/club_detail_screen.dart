import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'club_model.dart';

// a post inside a club's feed
class ClubPost {
  final String author;
  final String content;
  final String timeAgo;
  final bool isEvent;

  ClubPost({
    required this.author,
    required this.content,
    required this.timeAgo,
    this.isEvent = false,
  });
}

class ClubDetailScreen extends StatefulWidget {
  final Club club;
  final VoidCallback onToggleJoin;

  const ClubDetailScreen({
    super.key,
    required this.club,
    required this.onToggleJoin,
  });

  @override
  State<ClubDetailScreen> createState() => _ClubDetailScreenState();
}

class _ClubDetailScreenState extends State<ClubDetailScreen> {
  // sample posts for each club - in a real app these would come from the backend
  final List<ClubPost> _posts = [
    ClubPost(
      author: 'Amara N.',
      content:
          'Excited to announce our upcoming hackathon this Friday at the Innovation Hub! Come build with us.',
      timeAgo: '2h ago',
      isEvent: true,
    ),
    ClubPost(
      author: 'Kwame T.',
      content:
          "Recap from last week's workshop on machine learning fundamentals — slides are now in the shared drive.",
      timeAgo: '1d ago',
    ),
    ClubPost(
      author: 'Sana O.',
      content:
          "Looking for a partner for the design challenge on Thursday. If you're in, reply here!",
      timeAgo: '2d ago',
    ),
    ClubPost(
      author: 'Fatou B.',
      content:
          'Just dropped a new resource list for anyone preparing for internship applications this semester.',
      timeAgo: '3d ago',
    ),
  ];

  void _handleJoinLeave() {
    widget.onToggleJoin();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final club = widget.club;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        centerTitle: true,
        title: Text(
          club.name,
          style: const TextStyle(
            color: AppTheme.textLight,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: AppTheme.textLight, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          _buildClubHeader(club),
          const SizedBox(height: 20),
          _buildPostsSection(),
        ],
      ),
    );
  }

  Widget _buildClubHeader(Club club) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(club.icon, color: AppTheme.primary, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      club.name,
                      style: const TextStyle(
                        color: AppTheme.textLight,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${club.memberCount} members',
                      style: const TextStyle(
                          color: AppTheme.textMuted, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            club.description,
            style: const TextStyle(
                color: AppTheme.textMuted, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 12),
          // category tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              club.category,
              style: const TextStyle(
                color: AppTheme.primary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: _handleJoinLeave,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    club.isJoined ? Colors.transparent : AppTheme.primary,
                foregroundColor:
                    club.isJoined ? AppTheme.primary : Colors.black,
                side: club.isJoined
                    ? const BorderSide(color: AppTheme.primary)
                    : BorderSide.none,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text(
                club.isJoined ? 'Leave Club' : 'Join Club',
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Posts',
          style: TextStyle(
            color: AppTheme.textLight,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ..._posts.map((p) => _buildPostCard(p)),
      ],
    );
  }

  Widget _buildPostCard(ClubPost post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: post.isEvent
            ? Border.all(color: AppTheme.primary.withOpacity(0.3))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: AppTheme.primary.withOpacity(0.2),
                child: Text(
                  post.author[0],
                  style: const TextStyle(
                    color: AppTheme.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  post.author,
                  style: const TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (post.isEvent)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Event',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const SizedBox(width: 6),
              Text(
                post.timeAgo,
                style: const TextStyle(
                    color: AppTheme.textMuted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            post.content,
            style: const TextStyle(
                color: AppTheme.textMuted, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }
}
