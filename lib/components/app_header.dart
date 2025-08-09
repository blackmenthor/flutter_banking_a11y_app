import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final String appName;
  final Color logoColor;
  final int notificationCount;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;

  const AppHeader({
    super.key,
    this.appName = 'Jago',
    this.logoColor = Colors.orange,
    this.notificationCount = 0,
    this.onProfileTap,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: logoColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                appName.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            appName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Semantics(
            label: 'Profile',
            hint: 'Double tap to view profile',
            button: true,
            child: InkWell(
              onTap: onProfileTap ?? () {},
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.grey, size: 24),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Semantics(
            label: 'Notifications',
            hint: notificationCount > 0
                ? '$notificationCount new notifications. Double tap to view notifications'
                : 'No new notifications. Double tap to view notifications',
            button: true,
            child: InkWell(
              onTap: onNotificationTap ?? () {},
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: 44,
                height: 44,
                padding: const EdgeInsets.all(8),
                child: Stack(
                  children: [
                    const Icon(Icons.notifications, size: 28),
                    if (notificationCount > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              notificationCount > 99 ? '99+' : '$notificationCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}