import 'package:flutter/material.dart';

void main() {
  runApp(const NotificationsApp());
}

class NotificationsApp extends StatelessWidget {
  const NotificationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const NotificationsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text('Notifications', style: TextStyle(color: Colors.black)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Mark all as read',
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader(title: 'Today'),

          const NotificationTile(
            iconUrl: 'https://cdn-icons-png.flaticon.com/128/3204/3204214.png',
            title: 'Product Management',
            subtitle: 'Dribbble Inc.',
            time: 'Just now',
          ),
          const NotificationTile(
            iconUrl: 'https://cdn-icons-png.flaticon.com/128/11823/11823292.png',
            title: 'Software Engineer',
            subtitle: 'Twitter Inc.',
            time: '2 hr ago',
          ),
          const SectionHeader(title: 'Yesterday'),
          const NotificationTile(
            iconUrl: 'https://cdn-icons-png.flaticon.com/128/17534/17534836.png',
            title: 'Application rejected',
            subtitle: 'Your application “UI Designer” for Xeon Agency has ...',
            time: '5:12 pm',
            backgroundColor: Color(0xFFFFEBEB),
          ),
          const NotificationTile(
            iconUrl: 'https://cdn-icons-png.flaticon.com/128/13670/13670393.png',
            title: 'Product Management',
            subtitle: 'Snapchat',
            time: '2:25 pm',
          ),
          const NotificationTile(
            iconUrl: 'https://cdn-icons-png.flaticon.com/128/5582/5582872.png',
            title: 'Account Setup Successful!',
            subtitle: 'Your account creation is successful...',
            time: '12:30 pm',
            backgroundColor: Color(0xFFE9FFF3),
          ),
          const NotificationTile(
            iconUrl: 'https://cdn-icons-png.flaticon.com/128/12028/12028164.png',
            title: 'Network Administrator',
            subtitle: 'WeChat',
            time: '8:55 am',
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String iconUrl;
  final String title;
  final String subtitle;
  final String time;
  final Color backgroundColor;

  const NotificationTile({
    super.key,
    required this.iconUrl,
    required this.title,
    required this.subtitle,
    required this.time,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade200,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(iconUrl, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

 
 
 
