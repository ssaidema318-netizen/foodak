import 'package:flutter/material.dart';
import 'package:food_delivery/widgets/menu_Item.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(padding: EdgeInsets.all(16),
      child: Column(
        children: [
          MenuItem(
            title: "Past Orders",
            icon: Icons.history,
            ontap: () {
              debugPrint("Past Orders");
            },
          ),
          SizedBox(height: 16),
          Divider(thickness: 2,
          indent: 10,
          endIndent: 10,),
          MenuItem(title: "Available Vouchers", icon: Icons.event_available_outlined, ontap:() {
              debugPrint("Available Vouchers");
            },),
            SizedBox(height: 16),
            const Divider(thickness: 2,
          indent: 10,
          endIndent: 10,),
          MenuItem(
            title: "Delivery Address",
            icon: Icons.location_on_outlined,
            ontap: () {
              debugPrint("Delivery Address");
            },
          ),
          SizedBox(height: 16),
          Divider(thickness: 2,
          indent: 10,
          endIndent: 10,),
          MenuItem(
            title: "Settings",
            icon: Icons.settings,
            ontap: () {
              debugPrint("Settings");
            },
          ),
          
        ],
      ),
      ),
    );
  }
}