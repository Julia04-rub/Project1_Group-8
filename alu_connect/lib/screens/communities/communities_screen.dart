import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'club_model.dart';
import 'club_detail_screen.dart';
import 'my_rsvps_screen.dart';

class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // mock clubs data
  final List<Club> _clubs = [
    Club(
      id: '1',
      name: 'ALU Tech Club',
      description: 'Building the next generation of African tech leaders.',
      category: 'Technology',
      icon: Icons.computer_outlined,
      memberCount: 142,
    ),
    Club(
      id: '2',
      name: 'Entrepreneurship Hub',
      description: 'For students building startups and side projects.',
      category: 'Business',
      icon: Icons.rocket_launch_outlined,
      memberCount: 98,
      isJoined: true,
    ),
    Club(
      id: '3',
      name: 'ALU Arts & Culture',
      description: 'Celebrating creativity, music, and African heritage.',
      category: 'Arts',
      icon: Icons.palette_outlined,
      memberCount: 75,
    ),
    Club(
      id: '4',
      name: 'Debate Society',
      description: 'Sharpening critical thinking through structured debate.',
      category: 'Leadership',
      icon: Icons.record_voice_over_outlined,
      memberCount: 53,
      isJoined: true,
    ),
    Club(
      id: '5',
      name: 'Environment Club',
      description: 'Sustainable campus initiatives and green projects.',
      category: 'Sustainability',
      icon: Icons.eco_outlined,
      memberCount: 61,
    ),
    Club(
      id: '6',
      name: 'Sports & Fitness',
      description: 'Football, basketball, and fitness challenges on campus.',
      category: 'Sports',
      icon: Icons.sports_soccer_outlined,
      memberCount: 110,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Club> get _myClubs => _clubs.where((c) => c.isJoined).toList();

  void _toggleJoin(Club club) {
    setState(() {
      club.isJoined = !club.isJoined;
    });
  }

  // navigate to club detail and refresh on return
  void _openClub(Club club) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ClubDetailScreen(
          club: club,
          onToggleJoin: () => _toggleJoin(club),
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 8),
            _buildTabBar(),
            const SizedBox(height: 4),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildClubList(_clubs),
                  _buildClubList(_myClubs),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new,
                color: AppTheme.textLight, size: 18),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Communities',
              style: TextStyle(
                color: AppTheme.textLight,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MyRsvpsScreen()),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: const [
                  Icon(Icons.event_available, color: AppTheme.primary, size: 16),
                  SizedBox(width: 5),
                  Text(
                    'My RSVPs',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: TabBar(
          controller: _tabController,
          indicator: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          labelColor: Colors.black,
          unselectedLabelColor: AppTheme.textMuted,
          labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          dividerColor: Colors.transparent,
          tabs: const [
            Tab(text: 'All Clubs'),
            Tab(text: 'My Clubs'),
          ],
        ),
      ),
    );
  }

  Widget _buildClubList(List<Club> clubs) {
    if (clubs.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.group_outlined, color: AppTheme.textMuted, size: 48),
            SizedBox(height: 12),
            Text(
              "You haven't joined any clubs yet.",
              style: TextStyle(color: AppTheme.textMuted, fontSize: 14),
            ),
            SizedBox(height: 4),
            Text(
              'Go to All Clubs to find your community.',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      itemCount: clubs.length,
      itemBuilder: (context, i) => _buildClubCard(clubs[i]),
    );
  }

  Widget _buildClubCard(Club club) {
    return GestureDetector(
      onTap: () => _openClub(club),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(club.icon, color: AppTheme.primary, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    club.name,
                    style: const TextStyle(
                      color: AppTheme.textLight,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    club.description,
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${club.memberCount} members  •  ${club.category}',
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // join/leave button
            GestureDetector(
              onTap: () => _toggleJoin(club),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: club.isJoined ? Colors.transparent : AppTheme.primary,
                  border: Border.all(
                    color: club.isJoined ? AppTheme.primary : Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  club.isJoined ? 'Joined' : 'Join',
                  style: TextStyle(
                    color: club.isJoined ? AppTheme.primary : Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
