

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Carts extends StatelessWidget {
  const Carts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart Page"),),
      body: Center(child:Text(" Welcome To Cart Page ") ,),
    );
  }
}
