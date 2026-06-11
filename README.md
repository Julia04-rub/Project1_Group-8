# ALU Connect

A Flutter mobile application that helps African Leadership University (ALU) students discover campus opportunities, join clubs, and stay connected with their community.

---

## Overview

ALU Connect is a student engagement platform built for the ALU Kigali campus. It surfaces events, hackathons, workshops, internships, and leadership opportunities in a single feed, and lets students join clubs and RSVP to events — all within a dark-themed, mobile-first interface.

---

## Features

| Screen | What it does |
|
| Splash | Animated branded launch screen |
| Login / Sign Up | Student authentication flow |
| Home Feed | Opportunity feed with category filters (Hackathon, Workshop, Internship, Leadership, Event); highlights events closing within 48 hours |
| Event Detail | Full event info with RSVP (Going / Interested) |
| Explore | Live search across events, clubs, and opportunities with filter chips |
| Communities | Browse and join campus clubs; tabbed All Clubs / My Clubs view |
| Club Detail | Club posts feed with in-app post creation |
| My RSVPs | All your RSVPs in one place with cancel support |
| Profile | Student stats (events, communities, connections) and account settings |

---

## Project Structure

```text
alu_connect/
└── lib/
    ├── main.dart                   # App entry point
    ├── theme/
    │   └── app_theme.dart          # Dark theme + color palette
    ├── models/
    │   └── opportunity.dart        # Opportunity data model
    ├── data/
    │   └── mock_data.dart          # Seed data for all screens
    ├── widgets/
    │   └── opportunity_card.dart   # Reusable event/opportunity card
    └── screens/
        ├── auth/
        │   ├── splash_screen.dart
        │   ├── login_screen.dart
        │   └── signup_screen.dart
        ├── home/
        │   ├── home_screen.dart
        │   ├── main_navigation.dart
        │   └── event_detail_screen.dart
        ├── explore/
        │   └── explore_screen.dart
        ├── communities/
        │   ├── communities_screen.dart
        │   ├── club_model.dart
        │   ├── club_detail_screen.dart
        │   ├── create_post_screen.dart
        │   └── my_rsvps_screen.dart
        └── profile/
            └── profile_screen.dart
```

---

## Tech Stack

- **Framework**: Flutter (Dart)
- **UI**: Material Design 3, dark theme, `#FFC107` gold accent
- **State**: `StatefulWidget` with `setState`
- **Data**: In-memory mock data (no backend)
- **Min SDK**: Flutter `^3.11.5` / Dart `^3.11.5`

---

## Getting Started

**Prerequisites**: Flutter SDK installed and a connected device or emulator.

```bash
# Install dependencies
cd alu_connect
flutter pub get

# Run on a connected device
flutter run
```

To run on a specific platform:

```bash
flutter run -d android
flutter run -d ios
flutter run -d chrome    # Web
```

---

## Team — Group 8

| Name | GitHub | Contribution |
| --- | --- | --- |
| Steven Kayitare | stevenalu | Home screen, profile screen, bottom navigation |
| Julia Rubibi | Julia04-rub | Home feed, Explore screen, Event Detail, RSVP integration |
| Tito Sibo | Tito-21 | Communities, Club Detail, Create Post, My RSVPs |
| Paul Muwanguzi | | Authentication screens, project setup |

---

## Screenshots

> Add screenshots here once the UI is finalized.

---

## Course

BSE Flutter Group Project — African Leadership University, 2026
