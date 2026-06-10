class Opportunity {
  final String id;
  final String title;
  final String category;
  final String organizer;
  final String description;
  final String location;
  final DateTime date;
  int rsvpCount;
  bool isRsvped;

  Opportunity({
    required this.id,
    required this.title,
    required this.category,
    required this.organizer,
    required this.description,
    required this.location,
    required this.date,
    this.rsvpCount = 0,
    this.isRsvped = false,
  });
}