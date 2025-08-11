import 'package:flutter/material.dart';

class ActiveSessionsScreen extends StatelessWidget {
  const ActiveSessionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Example session data
    final sessions = [
      {'device': 'Dell Pc', 'time': '4D ago'},
      {'device': 'Hp Pc', 'time': '4D ago'},
      {'device': 'Dell Pc', 'time': '4D ago'},
      {'device': 'Dell Pc', 'time': '4D ago'},
    ];
    return Container(
      color: const Color(0xFF323b40),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Active Sessions',
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              color: Colors.white.withOpacity(0.4),
            ),
            const SizedBox(height: 32),
            ...sessions.map((session) => Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            session['device']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            session['time']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFc89849),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  height: 2,
                  color: Colors.white.withOpacity(0.2),
                ),
                const SizedBox(height: 8),
              ],
            )),
          ],
        ),
      ),
    );
  }
} 