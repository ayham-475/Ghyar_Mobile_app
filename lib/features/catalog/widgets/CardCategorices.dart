

import 'package:first_app/learning/CardIcon.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../../learning/Carts.dart';
import '../../../learning/Settings.dart';
import '../../../learning/Users.dart';

class Cardcategorices extends StatelessWidget {
  const Cardcategorices({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Row(

      mainAxisAlignment:MainAxisAlignment.spaceEvenly,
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
    );



  }
}
