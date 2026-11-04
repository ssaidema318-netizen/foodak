import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({super.key,required this.title,
   this.subtitle,required this.icon,
   required this.ontap});
   final String title;
   final String? subtitle;
   final IconData icon;
   final VoidCallback ontap;


  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
      leading: Icon(icon,color:  Colors.orange,size: 40,),
      trailing: Icon(Icons.chevron_right,size: 40,color: Colors.orange,),
      subtitle: subtitle!=null?Text(subtitle!):null,
      onTap: ontap,
    );
  }
}