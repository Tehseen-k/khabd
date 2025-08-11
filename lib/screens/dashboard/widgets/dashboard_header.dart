import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32, left: 32, right: 32, bottom: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Dashboard',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFc89849), width: 1.5),
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                ),
                padding: const EdgeInsets.all(8),
                child: const Icon(Icons.notifications_none, color: Color(0xFFc89849), size: 28),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 3,
            color: Colors.white.withOpacity(0.4),
            margin: const EdgeInsets.only(right: 0),
          ),
        ],
      ),
    );
  }
} 