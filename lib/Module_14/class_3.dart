import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MFourteenClassThree extends StatefulWidget {
  const MFourteenClassThree({super.key});

  @override
  State<MFourteenClassThree> createState() => _MFourteenClassThreeState();
}

class _MFourteenClassThreeState extends State<MFourteenClassThree> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Tab Bar'),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(50),
            child: Container(
              color: Colors.cyan,
              child: TabBar(
                indicator: BoxDecoration(

                ),
                labelColor: Colors.white,
                //isScrollable: true,
                  tabs: [
                    Tab(
                      icon: Icon(Icons.home),
                      text: 'Home',
                    ),
                    Tab(
                      icon: Icon(Icons.favorite),
                      text: 'fav',
                    ),
                    Tab(
                      icon: Icon(Icons.settings),
                      text: 'Setting',
                    ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),
                    // Tab(
                    //   icon: Icon(Icons.home),
                    //   text: 'Home',
                    // ),

                  ]),
            ),
          ),
        ),
        body: TabBarView(children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.yellow,
            ),
            child: Center(child: Text('Home',style: TextStyle(fontSize: 35,color: Colors.red,fontWeight: FontWeight.bold),)),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.green,
            ),
            child: Center(child: Text('Fav',style: TextStyle(fontSize: 35,color: Colors.red,fontWeight: FontWeight.bold),)),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.cyanAccent,
            ),
            child: Center(child: Text('Setting',style: TextStyle(fontSize: 35,color: Colors.red,fontWeight: FontWeight.bold),)),
          ),
          // Container(
          //   decoration: BoxDecoration(
          //     color: Colors.yellow,
          //   ),
          //   child: Center(child: Text('Home',style: TextStyle(fontSize: 35,color: Colors.red,fontWeight: FontWeight.bold),)),
          // ),
        ]),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Column(
                children: [
                  Text('This is drawer header')
                ],

              )),
              ListTile(
                title: Text('Line 1'),
              ),
              Divider(),
              ListTile(
                title: Text('Line 2'),
              ),
              Divider(),
              ListTile(
                title: Text('Line 3'),
              ),
              Divider(),
              ListTile(
                title: Text('Line 4'),
              ),
              Divider()
            ],
          ),
        ),
      ),
    );
  }
}
