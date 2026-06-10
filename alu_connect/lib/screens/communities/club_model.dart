import 'package:flutter/material.dart';

// Club data model - used across the communities screens
class Club {
  final String id;
  final String name;
  final String description;
  final String category;
  final IconData icon;
  final int memberCount;
  bool isJoined;

  Club({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.icon,
    required this.memberCount,
    this.isJoined = false,
  });
}

enum RsvpStatus { going, interested }

class RsvpItem {
  final String eventName;
  final String clubName;
  final String date;
  final String location;
  final IconData icon;
  RsvpStatus status;

  RsvpItem({
    required this.eventName,
    required this.clubName,
    required this.date,
    required this.location,
    required this.icon,
    required this.status,
  });
}
