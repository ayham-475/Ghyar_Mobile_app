

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Cards extends StatelessWidget {

   Cards({super.key});
  final List parts = [
    {"Title":"فلتر زيت","subTitle":"","Price":290,"image":"image"},
    {"Title":" محرك هواء","subTitle":"","Price":100,"image":"image"},
    {"Title":"اقراص فرامل","subTitle":"","Price":120,"image":"image"},
    {"Title":"محرك غاز","subTitle":"","Price":220,"image":"image"},
    {"Title":"ديناموا","subTitle":"","Price":200,"image":"image"},
  ];
  @override
  Widget build(BuildContext context) {
    return
      ListView.builder(itemBuilder: (context,idx){
        return Card(

          child: ListTile(
            title: Text(parts[idx]["title"]),
            subtitle: Text(parts[idx]["subTitle"]),

          ),
        );

      });
  }
}
