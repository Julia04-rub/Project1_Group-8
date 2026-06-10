import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../models/opportunity.dart';
import '../../widgets/opportunity_card.dart';
import '../explore/explore_screen.dart';
import 'event_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _categories = [
    'All', 'Hackathon', 'Workshop', 'Internship', 'Leadership', 'Event'
  ];

  String _selectedCategory = 'All';

  List<Opportunity> get _featured {
    return mockOpportunities.where((o) {
      final hours = o.date.difference(DateTime.now()).inHours;
      return hours > 0 && hours <= 48;
    }).toList();
  }

  List<Opportunity> get _filtered {
    if (_selectedCategory == 'All') return mockOpportunities;
    return mockOpportunities
        .where((o) => o.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildCategoryTabs(),
            Expanded(
              child: _selectedIndex == 0
                  ? _buildFeedTab()
                  : const ExploreScreen(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ALU Connect',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Text(
                'Discover what\'s happening',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFFC107).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.notifications_outlined,
              color: Color(0xFFFFC107),
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final selected = cat == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFFFC107)
                    : Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                cat,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.black : Colors.grey[400],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeedTab() {
    return ListView(
      padding: const EdgeInsets.only(top: 16, bottom: 24),
      children: [
        if (_featured.isNotEmpty && _selectedCategory == 'All') ...[
          _buildSectionTitle('Closing Soon'),
          ..._featured.map((o) => OpportunityCard(
                opportunity: o,
                onTap: () => _goToDetail(o),
              )),
          _buildSectionTitle('All Opportunities'),
        ],
        ..._filtered
            .where((o) {
              if (_featured.isNotEmpty && _selectedCategory == 'All') {
                return !_featured.contains(o);
              }
              return true;
            })
            .map((o) => OpportunityCard(
                  opportunity: o,
                  onTap: () => _goToDetail(o),
                )),
        if (_filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Column(
              children: [
                Icon(Icons.search_off, size: 48, color: Colors.grey[700]),
                const SizedBox(height: 12),
                Text(
                  'No $_selectedCategory opportunities yet',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFFFFC107),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: const Color(0xFFFFC107),
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
        ],
      ),
    );
  }

  void _goToDetail(Opportunity o) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EventDetailScreen(opportunity: o)),
    );
  }
}