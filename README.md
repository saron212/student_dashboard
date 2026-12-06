# Modern Student Dashboard App UI

## About the Project

The Modern Student Dashboard App UI is a Flutter application that gives university students a single, polished place to view their academic information. It presents a profile header, key academic statistics, quick actions, recent activity, and enrolled courses with progress tracking in one continuously scrollable screen. The interface follows Material 3 principles with a clean lavender background, purple accents, rounded cards, subtle shadows, and an interactive Quick Actions grid.

## Application Screenshot

![Modern Student Dashboard App UI](docs/screenshot.jpg)

## Features

- **Profile header** with a greeting, the student's name, and a circular avatar.
- **Statistics overview** showing courses enrolled, assignments due, GPA, and attendance.
- **Quick Actions grid** with four tappable actions (Schedule, Library, Grades, Messages) and a single active selection state.
- **Recent Activity** feed with icons, titles, and timestamps.
- **My Courses** carousel showing instructor, current week, and learning progress for each course.

## Widgets and Concepts Used

| Widget / Concept | How it is used |
| --- | --- |
| `Row` | Lays out the header greeting and avatar, activity items, and stat cards horizontally. |
| `Column` | Stacks the five dashboard sections and the content inside each card vertically. |
| `Container` | Draws the circular colored icon backgrounds and the colored top section of course cards. |
| `Expanded` | Gives the four statistic cards equal width and lets text fill available space. |
| `Card` | Provides the consistent white, rounded, subtly shadowed surfaces used across all sections. |
| `GridView.count` | Builds the 2 × 2 Quick Actions grid (`crossAxisCount: 2`). |
| `ListView.builder` | Generates the Recent Activity list (vertical) and the My Courses carousel (horizontal). |
| `CircleAvatar` | Displays the circular profile avatar in the header. |
| `SingleChildScrollView` | Makes the entire dashboard scroll vertically as one continuous screen. |
| `LinearProgressIndicator` | Shows each course's learning progress. |
| `SizedBox` | Adds consistent spacing and sets the fixed height of the courses carousel and fixed course card width. |
| `SafeArea` | Prevents content from overlapping system UI such as the status bar. |
| `IntrinsicHeight` | Keeps the four statistic cards at an equal height. |
| `InkWell` | Provides tap feedback for the Quick Actions cards. |
| `StatefulWidget` + `setState` | Manages the Quick Actions selection so only one card is active at a time. |
| Reusable widgets | `StatCard`, `QuickActionCard`, `ActivityItem`, and `CourseCard` encapsulate repeated UI. |
| Flutter theming | `MaterialApp` with a Material 3 `ThemeData`, a purple `ColorScheme.fromSeed`, and a lavender scaffold background. |
| `Icon`, `Text`, `Padding` | Provide iconography, typography, and consistent spacing throughout. |

> Note: `Stack` is not used in this project; all layouts are composed with `Row`, `Column`, and `Expanded`.

## Project Structure

```
lib/
├── main.dart
├── screens/
│   └── dashboard_screen.dart
└── widgets/
    ├── stat_card.dart
    ├── quick_action_card.dart
    ├── quick_actions_grid.dart
    ├── activity_item.dart
    └── course_card.dart
```

## Getting Started

Ensure you have Flutter installed, then from the project root run:

```bash
flutter pub get
flutter run
```

To verify the code quality and tests:

```bash
flutter analyze
flutter test
```

## Git Commit History

- `1cee819` — **Initial commit: Modern Student Dashboard UI** (2026-12-06): added the complete Flutter project, including the dashboard screen, reusable widgets, widget tests, and platform scaffolding.
- `0c880a8` — **Add dashboard application screenshot** (2026-12-06): added the application screenshot shown in this README at `docs/screenshot.jpg`.

The commits above document the initial project setup and the addition of the application screenshot. This README is updated in a follow-up documentation commit.
