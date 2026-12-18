import 'package:flutter/material.dart';
class Cardicon extends StatelessWidget {
  final IconData icon;
  final  String name;
  void Function()? onTap;
    Cardicon({super.key, required this.icon, required this.name,this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
     decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(20),
       color: Colors.grey[200],
     ),
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),

      child:InkWell(
        onTap:onTap ,
        child: Column(
        children: [
          Icon(icon,size: 50,fontWeight: FontWeight(30),), // Comma, not semicolon
          Text(name),
        ],
      ),
    )
    );
  }
}
