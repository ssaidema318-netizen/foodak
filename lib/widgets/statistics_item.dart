import 'package:flutter/material.dart';

class StatisticsItem extends StatelessWidget {
  const StatisticsItem({super.key, required this.title, required this.number});
  final String title;
  final int number;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number.toString(),
          style: const TextStyle(color: Colors.orange, fontSize: 25),
        ),

        const SizedBox(height: 20),
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
