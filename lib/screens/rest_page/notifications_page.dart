import 'package:flutter/material.dart';
import 'package:untitled2/screens/rest_page/home_page.dart';
import 'package:untitled2/screens/rest_page/profile_page.dart';
import 'package:untitled2/screens/rest_page/transfer_page.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  int _currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 16.0),
              child: Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                children: [
                  _buildSectionHeader('This Week'),
                  _buildNotificationItem(
                    title: 'Income Notifications',
                    date: '2022/12/12',
                    isIncome: true,
                  ),
                  _buildNotificationItem(
                    title: 'Expense Notifications',
                    date: '2022/12/11',
                    isIncome: false,
                  ),
                  const SizedBox(height: 16),
                  _buildSectionHeader('This Month'),
                  _buildNotificationItem(
                    title: 'Income Notifications',
                    date: '2022/12/12',
                    isIncome: true,
                  ),
                  _buildNotificationItem(
                    title: 'Expense Notifications',
                    date: '2022/12/11',
                    isIncome: false,
                  ),
                  _buildNotificationItem(
                    title: 'Expense Notifications',
                    date: '2022/12/11',
                    isIncome: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: BottomAppBar(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(Icons.home_outlined,
                      color: _currentIndex == 0 ? const Color(0xFF755CFF) : Colors.grey, size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomePage()),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.bar_chart_outlined,
                      color: _currentIndex == 1 ? const Color(0xFF755CFF) : Colors.grey, size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const TransferPage()),
                    );
                  },
                ),
                Transform.translate(
                  offset: const Offset(0, -10),
                  child: Container(
                    height: 56,
                    width: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF755CFF),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF755CFF).withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.notifications,
                      color: _currentIndex == 2 ? const Color(0xFF755CFF) : Colors.grey, size: 28),
                  onPressed: () => setState(() => _currentIndex = 2),
                ),
                IconButton(
                  icon: Icon(Icons.person_outline,
                      color: _currentIndex == 3 ? const Color(0xFF755CFF) : Colors.grey, size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ProfilePage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
  Widget _buildNotificationItem({
    required String title,
    required String date,
    required bool isIncome,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isIncome ? const Color(0xFFF3F0FF) : const Color(0xFFFFF2F2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              isIncome ? Icons.arrow_downward : Icons.arrow_upward,
              color: isIncome ? const Color(0xFF755CFF) : const Color(0xFFFF5C5C),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}