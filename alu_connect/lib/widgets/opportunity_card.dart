import 'package:flutter/material.dart';
import '../models/opportunity.dart';
import '../screens/communities/club_model.dart';

class OpportunityCard extends StatefulWidget {
  final Opportunity opportunity;
  final VoidCallback? onTap;

  const OpportunityCard({
    super.key,
    required this.opportunity,
    this.onTap,
  });

  @override
  State<OpportunityCard> createState() => _OpportunityCardState();
}

class _OpportunityCardState extends State<OpportunityCard> {
  late bool _isRsvped;
  late int _rsvpCount;

  @override
  void initState() {
    super.initState();
    _isRsvped = widget.opportunity.isRsvped;
    _rsvpCount = widget.opportunity.rsvpCount;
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
      rsvpStore.add(RsvpItem(
        eventName: o.title,
        clubName: o.organizer,
        date: _formatDate(o.date),
        location: o.location,
        icon: _categoryIcon(o.category),
        status: RsvpStatus.going,
      ));
    } else {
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

  Color _categoryColor(String category) {
    switch (category) {
      case 'Hackathon':  return const Color(0xFF7F77DD);
      case 'Workshop':   return const Color(0xFF1D9E75);
      case 'Internship': return const Color(0xFFD85A30);
      case 'Leadership': return const Color(0xFFBA7517);
      default:           return const Color(0xFF378ADD);
    }
  }

  bool get _isClosingSoon {
    final diff = widget.opportunity.date.difference(DateTime.now()).inHours;
    return diff > 0 && diff <= 48;
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan','Feb','Mar','Apr','May','Jun',
      'Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(widget.opportunity.category);

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.07)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Badge(label: widget.opportunity.category, color: color),
                if (_isClosingSoon) ...[
                  const SizedBox(width: 8),
                  _Badge(label: 'Closing soon', color: Colors.redAccent),
                ],
              ],
            ),
            const SizedBox(height: 10),
            Text(
              widget.opportunity.title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.opportunity.organizer,
              style: TextStyle(fontSize: 12, color: Colors.grey[400]),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 13, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  _formatDate(widget.opportunity.date),
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                const SizedBox(width: 12),
                Icon(Icons.location_on_outlined,
                    size: 13, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    widget.opportunity.location,
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.people_outline, size: 13, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  '$_rsvpCount going',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _toggleRsvp,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: _isRsvped ? color : Colors.transparent,
                      border: Border.all(color: color),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _isRsvped ? 'RSVPed ✓' : 'RSVP',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _isRsvped ? Colors.white : color,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}