import 'package:material_ui/material_ui.dart';

import '../widgets/activity_item.dart';
import '../widgets/course_card.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color _purple = Color(0xFF6C5CE7);
  static const Color _orange = Color(0xFFF39C12);
  static const Color _green = Color(0xFF27AE60);
  static const Color _blue = Color(0xFF2980B9);
  static const Color _teal = Color(0xFF16A085);
  static const Color _background = Color(0xFFF5F3FB);

  static const List<_ActivityData> _activities = [
    _ActivityData(
      icon: Icons.assignment_turned_in,
      color: _purple,
      title: 'Submitted Mobile Dev Assignment 3',
      time: '2 hours ago',
    ),
    _ActivityData(
      icon: Icons.grade,
      color: _green,
      title: 'New Grade Published',
      time: 'Yesterday',
    ),
    _ActivityData(
      icon: Icons.campaign,
      color: _orange,
      title: 'New Announcement Available',
      time: '2 days ago',
    ),
    _ActivityData(
      icon: Icons.message,
      color: _blue,
      title: 'Message Received',
      time: '3 days ago',
    ),
  ];

  static const List<_CourseData> _courses = [
    _CourseData(
      icon: Icons.phone_android,
      name: 'Mobile App Development',
      instructor: 'Mr. Abebe',
      week: 5,
      totalWeeks: 12,
      progress: 0.42,
      color: _purple,
    ),
    _CourseData(
      icon: Icons.storage,
      name: 'Database Systems',
      instructor: 'Mr. Mohammed',
      week: 5,
      totalWeeks: 12,
      progress: 0.42,
      color: _teal,
    ),
    _CourseData(
      icon: Icons.account_tree,
      name: 'Data Structures',
      instructor: 'Mr. Daniel',
      week: 7,
      totalWeeks: 12,
      progress: 0.58,
      color: _orange,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: 24),
              const _SectionTitle('Overview'),
              const SizedBox(height: 12),
              _buildStatistics(),
              const SizedBox(height: 24),
              const _SectionTitle('Quick Actions'),
              const SizedBox(height: 12),
              const QuickActionsGrid(),
              const SizedBox(height: 24),
              const _SectionTitle('Recent Activity'),
              const SizedBox(height: 12),
              _buildRecentActivity(),
              const SizedBox(height: 24),
              const _SectionTitle('My Courses'),
              const SizedBox(height: 12),
              _buildCourses(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatistics() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          Expanded(
            child: StatCard(
              icon: Icons.menu_book_rounded,
              value: '6',
              label: 'Courses Enrolled',
              color: _purple,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: StatCard(
              icon: Icons.assignment,
              value: '3',
              label: 'Assignments Due',
              color: _orange,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: StatCard(
              icon: Icons.star_rounded,
              value: '3.75',
              label: 'GPA',
              color: _green,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: StatCard(
              icon: Icons.event_available,
              value: '92%',
              label: 'Attendance',
              color: _blue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _activities.length,
      itemBuilder: (context, index) {
        final activity = _activities[index];
        return Padding(
          padding: EdgeInsets.only(
            bottom: index == _activities.length - 1 ? 0 : 10,
          ),
          child: ActivityItem(
            icon: activity.icon,
            color: activity.color,
            title: activity.title,
            time: activity.time,
          ),
        );
      },
    );
  }

  Widget _buildCourses() {
    return SizedBox(
      height: 224,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _courses.length,
        itemBuilder: (context, index) {
          final course = _courses[index];
          return Padding(
            padding: EdgeInsets.only(
              right: index == _courses.length - 1 ? 0 : 12,
            ),
            child: CourseCard(
              icon: course.icon,
              courseName: course.name,
              instructor: course.instructor,
              week: course.week,
              totalWeeks: course.totalWeeks,
              progress: course.progress,
              color: course.color,
            ),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 2),
              const Text(
                'Saron',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        CircleAvatar(
          radius: 28,
          backgroundColor: primary.withValues(alpha: 0.15),
          child: Icon(Icons.person, size: 30, color: primary),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

class _ActivityData {
  const _ActivityData({
    required this.icon,
    required this.color,
    required this.title,
    required this.time,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String time;
}

class _CourseData {
  const _CourseData({
    required this.icon,
    required this.name,
    required this.instructor,
    required this.week,
    required this.totalWeeks,
    required this.progress,
    required this.color,
  });

  final IconData icon;
  final String name;
  final String instructor;
  final int week;
  final int totalWeeks;
  final double progress;
  final Color color;
}
