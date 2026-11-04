import 'package:flutter/material.dart';
import 'package:food_delivery/widgets/statistics_item.dart';
class StatisticsSection extends StatelessWidget {
  const StatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(child: StatisticsItem(number: 50,title: "Order",)),
            VerticalDivider(),
            Expanded(child: StatisticsItem(number: 10,title: "Vouchers ",)),
          ],
        ),
      ),
    );
  }
}