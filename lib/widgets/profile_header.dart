import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key,
   required this.name,
    required this.email,
     required this.imagePath, required this.onEditPressed});

  final String name;
  final String email;
  final String imagePath;
  final VoidCallback onEditPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Padding(padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(imagePath,),
            
            radius: 55,
          ),
          const SizedBox(height: 16,),
          Text(name,style: const TextStyle(fontSize: 26,fontWeight: FontWeight.bold),),
          const SizedBox(height:16 ,),
          Text(email,style:const  TextStyle(fontSize: 15,fontWeight: FontWeight.w400,color: Colors.grey),),
          const SizedBox(height:16 ,),
          TextButton.icon(onPressed: onEditPressed, label: const Text("Edit"),
          icon:const Icon(Icons.edit),
          ),],
          ),
        
      )
      ,);
    
  }
}