import 'package:flutter/material.dart';

class GeneralButton extends StatelessWidget {
  const GeneralButton({super.key, required this.onPressed, required this.icon});
  final VoidCallback onPressed;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(color: const Color.fromARGB(255, 175, 172, 172),
      borderRadius: BorderRadius.circular(100)),
      child: IconButton(onPressed:onPressed, icon: icon),
    );
  }
}