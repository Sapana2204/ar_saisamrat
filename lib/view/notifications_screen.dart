
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/widgets/common_app_bar.dart';

class NotificationsScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const NotificationsScreen({
    super.key,
    this.onBack,
  });

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}
class _NotificationsScreenState
    extends State<NotificationsScreen> {

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'Appointment confirmed',
      'message':
      'Your visit with Dr. Aisha Mehta is confirmed.',
      'time': '2 min',
      'icon': Icons.calendar_month_rounded,
      'color': primary,
      'background': Color(0xFFEAF3FD),
      'isRead': false,
    },
    {
      'title': 'Lab result released',
      'message':
      'Your Lipid Profile is now available.',
      'time': '1 hr',
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF159DAD),
      'background': Color(0xFFEAF7F8),
      'isRead': false,
    },
    {
      'title': 'Prescription dispensed',
      'message':
      '20 of 30 Aspirin tablets were issued.',
      'time': 'Yesterday',
      'icon': Icons.medication_outlined,
      'color': Color(0xFF9871C9),
      'background': Color(0xFFF2EDFA),
      'isRead': false,
    },
  ];

  int get unreadCount =>
      notifications.where((item) => !item['isRead']).length;

  void markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification['isRead'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void markAsRead(int index) {
    if (notifications[index]['isRead']) return;

    setState(() {
      notifications[index]['isRead'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: CommonAppBar(
        title: 'Notifications',
        subtitle: 'Stay updated with your healthcare',
        onBackPressed: widget.onBack,
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // UNREAD HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(
                16, 18, 16, 15,
              ),
              child: Row(
                children: [

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.notifications_active_outlined,
                          color: primary,
                          size: 16,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          '$unreadCount unread',
                          style: const TextStyle(
                            color: darkPrimary,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  TextButton(
                    onPressed: unreadCount == 0
                        ? null
                        : markAllAsRead,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),
                    ),
                    child: Text(
                      'Mark all as read',
                      style: TextStyle(
                        color: unreadCount == 0
                            ? textLight
                            : primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // NOTIFICATION LIST
            Expanded(
              child: notifications.isEmpty
                  ? const Center(
                child: Text(
                  'No notifications yet',
                  style: TextStyle(
                    color: textSecondary,
                    fontSize: 12,
                  ),
                ),
              )
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  15, 0, 15, 20,
                ),
                itemCount: notifications.length,
                separatorBuilder: (_, __) =>
                const SizedBox(height: 11),
                itemBuilder: (context, index) {
                  return _notificationCard(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // NOTIFICATION CARD
  // ==========================================

  Widget _notificationCard(int index) {
    final notification = notifications[index];

    final bool isRead = notification['isRead'];

    final Color iconColor = notification['color'];
    final Color iconBackground = notification['background'];

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        markAsRead(index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isRead ? cardColor : const Color(0xFFFAFCFF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isRead ? borderColor : primary.withOpacity(0.35),
            width: isRead ? 0.8 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // NOTIFICATION ICON
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                notification['icon'],
                color: iconColor,
                size: 21,
              ),
            ),

            const SizedBox(width: 12),

            // NOTIFICATION DETAILS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          notification['title'],
                          style: TextStyle(
                            color: textPrimary,
                            fontSize: 11,
                            fontWeight: isRead
                                ? FontWeight.w600
                                : FontWeight.bold,
                          ),
                        ),
                      ),

                      if (!isRead) ...[
                        const SizedBox(width: 7),
                        Container(
                          height: 8,
                          width: 8,
                          decoration: const BoxDecoration(
                            color: primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    notification['message'],
                    style: const TextStyle(
                      color: textSecondary,
                      fontSize: 10,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 9),

                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        color: textLight,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        notification['time'],
                        style: const TextStyle(
                          color: textLight,
                          fontSize: 9,
                        ),
                      ),

                      const Spacer(),

                      if (!isRead)
                        const Text(
                          'UNREAD',
                          style: TextStyle(
                            color: primary,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.4,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
