


import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'features/catalog/widgets/promo_hero_banner.dart';

class Homepage extends StatelessWidget {

  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.white70 ,
          title: Row(
             mainAxisAlignment: .spaceBetween,
            children: [

            IconButton(onPressed: ()=>{},
            icon: Icon(Icons.notification_add_outlined)),
            Center(child: Center(child: Text("غيار")) )


          ],),),
          body:SafeArea(child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(top: 10),
                child: PromoHeroBanner(
                  imageAssetPath: 'assets/images/hero_parts.png',

                ) ,
              )
            ],
          )),
      ),
      
    );
  }
}
