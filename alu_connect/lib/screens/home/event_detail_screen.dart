import 'package:flutter/material.dart';
import '../../models/opportunity.dart';
import '../communities/club_model.dart';

class EventDetailScreen extends StatefulWidget {
  final Opportunity opportunity;
  const EventDetailScreen({super.key, required this.opportunity});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late bool _isRsvped;
  late int _rsvpCount;

  final List<String> _avatars = ['AK', 'MR', 'JB', 'SN'];

  @override
  void initState() {
    super.initState();
    _isRsvped = widget.opportunity.isRsvped;
    _rsvpCount = widget.opportunity.rsvpCount;
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Hackathon':  return const Color(0xFF7F77DD);
      case 'Workshop':   return const Color(0xFF1D9E75);
      case 'Internship': return const Color(0xFFD85A30);
      case 'Leadership': return const Color(0xFFBA7517);
      default:           return const Color(0xFF378ADD);
    }
  }

  void _toggleRsvp() {
    setState(() {
      _isRsvped = !_isRsvped;
      _rsvpCount += _isRsvped ? 1 : -1;
      widget.opportunity.isRsvped = _isRsvped;
      widget.opportunity.rsvpCount = _rsvpCount;
    });

    final o = widget.opportunity;
    if (_isRsvped) {
      // add to the shared RSVP store so MyRsvpsScreen picks it up
      rsvpStore.add(RsvpItem(
        eventName: o.title,
        clubName: o.organizer,
        date: _formatDate(o.date),
        location: o.location,
        icon: _categoryIcon(o.category),
        status: RsvpStatus.going,
      ));
    } else {
      // remove by title when user cancels
      rsvpStore.removeWhere((r) => r.eventName == o.title);
    }
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Hackathon':  return Icons.computer_outlined;
      case 'Workshop':   return Icons.school_outlined;
      case 'Internship': return Icons.work_outlined;
      case 'Leadership': return Icons.record_voice_over_outlined;
      default:           return Icons.event_outlined;
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'January','February','March','April','May','June',
      'July','August','September','October','November','December'
    ];
    const days = [
      'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'
    ];
    return '${days[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(widget.opportunity.category);
    final o = widget.opportunity;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: color.withOpacity(0.85),
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: color.withOpacity(0.25),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: color.withOpacity(0.5)),
                        ),
                        child: Text(
                          o.category,
                          style: TextStyle(
                            color: color,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          o.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow(Icons.business_outlined, o.organizer),
                  const SizedBox(height: 12),
                  _infoRow(Icons.calendar_today_outlined, _formatDate(o.date)),
                  const SizedBox(height: 12),
                  _infoRow(Icons.location_on_outlined, o.location),
                  const SizedBox(height: 24),
                  const Text(
                    'About this opportunity',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    o.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const Text(
                        'Who\'s going',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      ..._avatars.map((initials) => Container(
                            margin: const EdgeInsets.only(right: 6),
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                  color: color.withOpacity(0.4)),
                            ),
                            child: Center(
                              child: Text(
                                initials,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: color,
                                ),
                              ),
                            ),
                          )),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Center(
                          child: Text(
                            '+${_rsvpCount - 4}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: _toggleRsvp,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: _isRsvped
                              ? Colors.transparent
                              : const Color(0xFFFFC107),
                          border: Border.all(
                            color: _isRsvped
                                ? Colors.grey[600]!
                                : const Color(0xFFFFC107),
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                            _isRsvped
                                ? 'Cancel RSVP  ($_rsvpCount going)'
                                : 'RSVP Now  ·  $_rsvpCount going',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: _isRsvped
                                  ? Colors.grey[400]
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFFFFC107)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.white),
          ),
        ),
      ],
    );
  }
}