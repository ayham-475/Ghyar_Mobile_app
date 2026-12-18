import 'Carts.dart';
import 'package:flutter/material.dart';
import 'CardIcon.dart';
import 'Settings.dart';
import 'Users.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("navigation"),
      ),
      body: GridView(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        children: [
          Cardicon(icon: Icons.person_outlined, name: 'Person',onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Users()));
          },),
          Cardicon(icon: Icons.settings, name: 'Setting',onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Settings()));
          },),
          Cardicon(icon: Icons.card_travel, name: 'Cart',onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Carts()));
          },),
          Cardicon(icon: Icons.facebook_outlined, name: 'Facebook',onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Carts()));
          },),
          Cardicon(icon: Icons.phone, name: 'Contact',onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Carts()));
          },),
          Cardicon(icon: Icons.shop_2_outlined, name: 'Shop',onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Carts()));
          },),

        ],
      ),
    );
  }
}