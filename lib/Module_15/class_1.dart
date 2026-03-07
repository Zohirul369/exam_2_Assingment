import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Module_13/class_4.dart';
import '../Module_14/class_1.dart';
import '../Module_14/class_2.dart';
import '../Module_14/class_3.dart';
 
class M15Class1 extends StatefulWidget {
  const M15Class1({super.key});

  @override
  State<M15Class1> createState() => _M15Class1State();
}

class _M15Class1State extends State<M15Class1> {
  int _selectedIndex = 0 ;

  List<Widget> _screens = [
    MFourteenClassOne(),
    MFourteenClassTwo(),
    MFourteenClassThree(),
    MThirClassFour()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[
        _selectedIndex
      ],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,

        onTap: (index){
          setState(() {
            _selectedIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.message),label: 'message'),
            BottomNavigationBarItem(icon: Icon(Icons.search),label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'Setting'),
          ]),
      appBar: AppBar(
        title: Text('Bottom Nav Bar'),
      ),
    );
  }
}
