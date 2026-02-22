import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // با لیست خالی شروع می‌کنیم
  List<Map<String, dynamic>> notifications = [];

  // متد افزودن نوتیف جدید
  void _addNotification() {
    setState(() {
      // هر نوتیف جدید می‌تواند تصادفی NEW باشد یا همیشه true
      notifications.add({
        "isNew": true, // یا می‌توانید از bool.fromEnvironment استفاده کنید
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black54),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        // دکمه افزودن نوتیف
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black54),
            onPressed: _addNotification,
          ),
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyState(size)
          : _buildNotificationList(size),
    );
  }

  Widget _buildNotificationList(Size size) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.05,
        vertical: 10,
      ),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final item = notifications[index];
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: size.height * 0.022),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 5),
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black12.withOpacity(0.08)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    child: Image.asset(
                      'assets/SVG/Streak2.png',
                      width: 46,
                      height: 46,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Waaaa, New Streak!',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Posuere magna dapibus ornare tempor \nsit purus nunc mattis.',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: size.width * 0.028,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (item['isNew'])
              Positioned(
                top: -10,
                right: 18,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5A5F),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'NEW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildEmptyState(Size size) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/SVG/notif.png', // مطمئن شوید مسیر درست است
              height: size.height * 0.28,
            ),
            SizedBox(height: size.height * 0.04),
            const Text(
              'Hmm, none message',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Posuere magna dapibus ornare tempor sit \npurus nunc mattis.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black45, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
