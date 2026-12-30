

// nothing  happens  any
// nothing  happens  any // nothing  happens  any 
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});
  GlobalKey<ScaffoldState> scaffoldkey =GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (val){
          // setState((
          //
          // ))
        },
          currentIndex: 0,
          backgroundColor: Colors.white,
          selectedFontSize: 15,
          unselectedFontSize: 20,
          selectedItemColor: Colors.black12,
          unselectedItemColor: Colors.white,

          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home)),
            BottomNavigationBarItem(icon: Icon(Icons.settings)),
            BottomNavigationBarItem(icon: Icon(Icons.account_balance)),
            BottomNavigationBarItem(icon: Icon(Icons.gamepad_rounded)),
            BottomNavigationBarItem(icon: Icon(Icons.more_horiz_sharp)),

      ]),
   key: scaffoldkey,
      drawer: Drawer(
        child: ListView(
          children: [
            Container(
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset("images/OIP.jfif",fit: BoxFit.cover,),
                    ),

                  ),
                  Expanded(child:
                      ListTile(
                        title: Text("Ayham"),
                        subtitle: Text("779549785"),
                      )

                  )
                ],

              ),
            ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home),
              onTap: (){},

            ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home),
              onTap: (){},

            ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home),
              onTap: (){},

            ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home),
              onTap: (){},

            ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home),
              onTap: (){},

            ),
          ],

        ),
      ),
      appBar: AppBar(
        title: Text(),



      ),
    )

  }
}
