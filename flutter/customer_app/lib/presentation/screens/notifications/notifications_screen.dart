import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E27),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Mark all as read
            },
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: Color(0xFF2E7AF5),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationItem(
            icon: Icons.local_offer_outlined,
            iconColor: const Color(0xFF2E7AF5),
            title: 'Special Offer!',
            message: 'Get 20% off on your next 5 rides. Use code: RIDE20',
            time: '2 min ago',
            isUnread: true,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.check_circle_outline,
            iconColor: Colors.green,
            title: 'Trip Completed',
            message: 'Your trip to Lekki Phase 1 has been completed successfully',
            time: '1 hour ago',
            isUnread: true,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.account_balance_wallet_outlined,
            iconColor: const Color(0xFF2E7AF5),
            title: 'Payment Received',
            message: 'Your wallet has been credited with ₦5,000',
            time: '3 hours ago',
            isUnread: false,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.star_outline,
            iconColor: Colors.amber,
            title: 'Rating Reminder',
            message: 'How was your trip with David? Rate your experience',
            time: '5 hours ago',
            isUnread: false,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.person_outline,
            iconColor: const Color(0xFF2E7AF5),
            title: 'Driver Assigned',
            message: 'David A. is on the way to pick you up',
            time: 'Yesterday',
            isUnread: false,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.local_offer_outlined,
            iconColor: Colors.orange,
            title: 'Weekend Special',
            message: 'Enjoy flat 15% off on all weekend rides',
            time: '2 days ago',
            isUnread: false,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.card_giftcard_outlined,
            iconColor: Colors.purple,
            title: 'Referral Bonus',
            message: 'You earned ₦1,000 for referring a friend!',
            time: '3 days ago',
            isUnread: false,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.update,
            iconColor: const Color(0xFF2E7AF5),
            title: 'App Update Available',
            message: 'Update to the latest version for better experience',
            time: '1 week ago',
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String message,
    required String time,
    required bool isUnread,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? const Color(0xFF1A1F3A) : const Color(0xFF151932),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnread
              ? const Color(0xFF2E7AF5).withOpacity(0.3)
              : Colors.transparent,
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: isUnread ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2E7AF5),
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.4),
                    fontSize: 12,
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
