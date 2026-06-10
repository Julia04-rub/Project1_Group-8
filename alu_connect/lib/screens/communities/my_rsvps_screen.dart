import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'club_model.dart';

class MyRsvpsScreen extends StatefulWidget {
  const MyRsvpsScreen({super.key});

  @override
  State<MyRsvpsScreen> createState() => _MyRsvpsScreenState();
}

class _MyRsvpsScreenState extends State<MyRsvpsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // mock RSVP data
  final List<RsvpItem> _rsvps = [
    RsvpItem(
      eventName: 'Tech Hackathon 2026',
      clubName: 'ALU Tech Club',
      date: 'Fri, June 14  ·  9:00 AM',
      location: 'Innovation Hub, Kigali',
      icon: Icons.computer_outlined,
      status: RsvpStatus.going,
    ),
    RsvpItem(
      eventName: 'Debate Championship',
      clubName: 'Debate Society',
      date: 'Sat, June 15  ·  2:00 PM',
      location: 'ALU Auditorium',
      icon: Icons.record_voice_over_outlined,
      status: RsvpStatus.going,
    ),
    RsvpItem(
      eventName: 'Startup Pitch Night',
      clubName: 'Entrepreneurship Hub',
      date: 'Mon, June 17  ·  6:00 PM',
      location: 'Main Hall',
      icon: Icons.rocket_launch_outlined,
      status: RsvpStatus.interested,
    ),
    RsvpItem(
      eventName: 'Campus Clean-Up Drive',
      clubName: 'Environment Club',
      date: 'Sat, June 21  ·  8:00 AM',
      location: 'ALU Grounds',
      icon: Icons.eco_outlined,
      status: RsvpStatus.interested,
    ),
    RsvpItem(
      eventName: 'Art Exhibition Night',
      clubName: 'ALU Arts & Culture',
      date: 'Wed, June 18  ·  5:00 PM',
      location: 'Student Center',
      icon: Icons.palette_outlined,
      status: RsvpStatus.interested,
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

  List<RsvpItem> get _goingList =>
      _rsvps.where((r) => r.status == RsvpStatus.going).toList();

  List<RsvpItem> get _interestedList =>
      _rsvps.where((r) => r.status == RsvpStatus.interested).toList();

  void _cancelRsvp(RsvpItem item) {
    setState(() {
      _rsvps.remove(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('RSVP for "${item.eventName}" removed'),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My RSVPs',
          style: TextStyle(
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
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.background,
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
                labelStyle: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600),
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(text: 'Going (${_goingList.length})'),
                  Tab(text: 'Interested (${_interestedList.length})'),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildRsvpList(_goingList),
          _buildRsvpList(_interestedList),
        ],
      ),
    );
  }

  Widget _buildRsvpList(List<RsvpItem> items) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.event_busy, color: AppTheme.textMuted, size: 48),
            SizedBox(height: 12),
            Text(
              'No events here yet.',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: items.length,
      itemBuilder: (context, i) => _buildRsvpCard(items[i]),
    );
  }

  Widget _buildRsvpCard(RsvpItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: AppTheme.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.eventName,
                  style: const TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.clubName,
                  style: const TextStyle(
                      color: AppTheme.primary, fontSize: 12),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.access_time,
                        color: AppTheme.textMuted, size: 12),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item.date,
                        style: const TextStyle(
                            color: AppTheme.textMuted, fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: AppTheme.textMuted, size: 12),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item.location,
                        style: const TextStyle(
                            color: AppTheme.textMuted, fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // tap X to cancel this RSVP
          GestureDetector(
            onTap: () => _cancelRsvp(item),
            child: const Padding(
              padding: EdgeInsets.all(4),
              child: Icon(Icons.close,
                  color: AppTheme.textMuted, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}
