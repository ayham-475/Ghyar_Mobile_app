


import 'package:first_app/features/catalog/widgets/Cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'features/catalog/widgets/CardCategorices.dart';
import 'features/catalog/widgets/promo_hero_banner.dart';
class Homepage extends StatelessWidget {

  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(

        appBar: AppBar(backgroundColor: Colors.white24 ,
          title: Row(
            crossAxisAlignment:.center,
             mainAxisAlignment: .spaceBetween,
            children: [
            IconButton(onPressed: ()=>{}, icon: Icon(Icons.notification_add_outlined)),
            Center(child: Center(child: Text("غيار")) ),
            IconButton(onPressed: ()=>{}, icon: Icon(Icons.menu_open_outlined))


          ],),),
          body:SafeArea(child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(top: 10),
                child: PromoHeroBanner(
                  imageAssetPath: 'assets/images/hero_parts.png',

                ) ,

              ),
              Container(
              child:
              TextField(

                cursorColor: Colors.white70,

                  focusNode:FocusNode(),
                  textDirection: TextDirection.rtl,
                  decoration:InputDecoration(),
                  cursorRadius:Radius.circular(20),
                  textAlign:TextAlign.center
              ),
              ),
              Cardcategorices(),
              // Cards()
            ],
          )),
      ),
      
    );
  }
}
