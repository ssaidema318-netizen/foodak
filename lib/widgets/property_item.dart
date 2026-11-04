import 'package:flutter/material.dart';

class PropertyItem extends StatelessWidget {
  const PropertyItem({super.key, required this.prpertyName, required this.prpertyValue});
  final String prpertyName;
  final String prpertyValue;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Chip(label: Text(prpertyName)),
        
      ],
    );
  }
}