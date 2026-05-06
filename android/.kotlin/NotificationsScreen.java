import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedIndex = 2;

  final List<Map<String, dynamic>> _todayNotifications = [
    {
      'title': 'Reach Yanes reply to your comment "Thanks"',
      'time': '2 hours ago',
      'icon': 'comment.png', // Using image instead of Icons.comment
      'iconColor': Colors.white,
    },
    {
      'title': 'Reach Yanes Like your comment "Welcome"',
      'time': '2 hours ago',
      'icon': Icons.thumb_up,
      'iconColor': Colors.white,
    },
    {
      'title': 'New Course Added "Become Millionaire"',
      'time': '2 hours ago',
      'icon': 'notification.png', // Using image instead of Icons.notifications
      'iconColor': Colors.white,
    },
  ];

  final List<Map<String, dynamic>> _yesterdayNotifications = [
    {
      'title': 'Reach Yanes reply to your comment "Thanks"',
      'time': '2 hours ago',
      'icon': 'comment.png', // Using image instead of Icons.comment
      'iconColor': Colors.black,
    },
    {
      'title': 'Reach Yanes Like your comment "Welcome"',
      'time': '2 hours ago',
      'icon': Icons.thumb_up,
      'iconColor': Colors.black,
    },
    {
      'title': 'Reach Yanes reply to your comment "Thanks"',
      'time': '2 hours ago',
      'icon': 'comment.png', // Using image instead of Icons.comment
      'iconColor': Colors.black,
    },
    {
      'title': 'Reach Yanes Like your comment "Welcome"',
      'time': '2 hours ago',
      'icon': Icons.thumb_up,
      'iconColor': Colors.black,
    },
  ];

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today Section
            if (_todayNotifications.isNotEmpty) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Today",
                  style: TextStyle(
                    color: Color(0xFF9C9DA1),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ..._todayNotifications.asMap().entries.map((entry) =>
                  _buildNotificationItem(entry.value, entry.key)
              ),
            ],

            // Yesterday Section
            if (_yesterdayNotifications.isNotEmpty) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Yesterday",
                  style: TextStyle(
                    color: Color(0xFF9C9DA1),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ..._yesterdayNotifications.asMap().entries.map((entry) =>
                  _buildNotificationItem(entry.value, entry.key)
              ),
            ],
            const SizedBox(height: 20,),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildNotificationItem(Map<String, dynamic> notification, int index) {
    // Different border radius for first card
    double borderRadius = 12;
    if (index == 0) {
      borderRadius = 20;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF24262B),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Row(
        children: [
          // Container with #FFFFFF80 background color
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0x80FFFFFF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: notification['icon'] is String
                ? Image.asset(
                    'assets/images/${notification['icon']}',
                    width: 24,
                    height: 24,
                    color: notification['iconColor'],
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.image_not_supported,
                        color: notification['iconColor'],
                        size: 24,
                      );
                    },
                  )
                : Icon(
                    notification['icon'],
                    color: notification['iconColor'],
                    size: 24,
                  ),
          ),
          const SizedBox(width: 14),
          // Notification Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification['title'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.05,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  notification['time'],
                  style: const TextStyle(
                    color: Color(0xFF9C9DA1),
                    fontSize: 12,
                    letterSpacing: 0.05,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}