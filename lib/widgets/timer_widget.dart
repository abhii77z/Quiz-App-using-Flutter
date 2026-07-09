import 'package:flutter/material.dart';

class TimerWidget extends StatelessWidget {
  final int timeLeft;

  const TimerWidget({super.key, required this.timeLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: timeLeft <= 5 ? Colors.red.shade100 : Colors.blue.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer, color: timeLeft <= 5 ? Colors.red : Colors.blue),
          const SizedBox(width: 8),
          Text(
            '$timeLeft s',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: timeLeft <= 5 ? Colors.red : Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}