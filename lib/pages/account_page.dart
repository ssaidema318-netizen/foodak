import 'package:flutter/material.dart';
import 'package:food_delivery/widgets/menu_section.dart';
import 'package:food_delivery/widgets/profile_header.dart';
import 'package:food_delivery/widgets/statistics_section.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(children: [
          ProfileHeader(name: 'Said Emam', email: 'saidemam@gmail.com', imagePath: 'assets/images/said.jpeg',onEditPressed: ()=>debugPrint("said"),),
          const SizedBox(height: 16,),
          
          StatisticsSection(),
          const SizedBox(height: 16,),
          MenuSection(),
          
          
        ],
        ),
      ),
    );
  }
}