import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../models/opportunity.dart';
import '../../widgets/opportunity_card.dart';
import '../home/event_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'All';

  final List<String> _filters = [
    'All', 'Events', 'Hackathon', 'Workshop', 'Internship', 'Leadership'
  ];

  List<Opportunity> get _results {
    return mockOpportunities.where((o) {
      final matchFilter = _selectedFilter == 'All' ||
          _selectedFilter == 'Events' ||
          o.category == _selectedFilter;
      final matchSearch =
          o.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          o.organizer.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          o.location.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchFilter && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: TextField(
            onChanged: (val) => setState(() => _searchQuery = val),
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Search events, clubs, opportunities...',
              hintStyle:
                  TextStyle(color: Colors.grey[600], fontSize: 13),
              prefixIcon:
                  Icon(Icons.search, color: Colors.grey[600], size: 20),
              suffixIcon: _searchQuery.isNotEmpty
                  ? GestureDetector(
                      onTap: () => setState(() => _searchQuery = ''),
                      child: Icon(Icons.close,
                          color: Colors.grey[600], size: 18),
                    )
                  : null,
              filled: true,
              fillColor: const Color(0xFF1E1E2E),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final f = _filters[index];
              final selected = f == _selectedFilter;
              return GestureDetector(
                onTap: () => setState(() => _selectedFilter = f),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFFFFC107)
                        : const Color(0xFF1E1E2E),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    f,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: selected ? Colors.black : Colors.grey[400],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            _searchQuery.isEmpty
                ? '${_results.length} opportunities available'
                : '${_results.length} results for "$_searchQuery"',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: _results.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.search_off,
                          size: 52, color: Colors.grey[800]),
                      const SizedBox(height: 12),
                      Text(
                        'Nothing found for "$_searchQuery"',
                        style: TextStyle(
                            color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Try a different keyword or filter',
                        style: TextStyle(
                            color: Colors.grey[700], fontSize: 12),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _results.length,
                  itemBuilder: (context, index) => OpportunityCard(
                    opportunity: _results[index],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EventDetailScreen(
                            opportunity: _results[index]),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}