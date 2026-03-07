import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_14/home.dart';

import 'Module_10/class_17d.dart';
import 'Module_11/class2.dart';
import 'Module_11/class3.dart';
import 'Module_11/class_1.dart';
import 'Module_12/class_1.dart';
import 'Module_12/class_1_grid.dart';
import 'Module_12/class_2.dart';
import 'Module_13/class_1.dart';
import 'Module_13/class_2.dart';
import 'Module_13/class_3.dart';
import 'Module_13/class_3_drag_drop.dart';
import 'Module_13/class_4.dart';
import 'Module_14/class_1.dart';
import 'Module_14/class_2.dart';
import 'Module_14/class_3.dart';
import 'Module_15/class_1.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "This is flutter course project",

      routes: {
        '/home' : (context)=> MFourteenClassThree(),
        '/logIn' : (context)=> MEleClass_2(),
        '/TabBar' : (context)=> MFourteenClassThree(),
        '/BottomNav' : (context)=> M15Class1(),
      },
      initialRoute: '/BottomNav',

      //home: MEleClass_2(),
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.lightBlue,

        ),
        //brightness: Brightness.dark,
        primaryColor: Colors.deepOrangeAccent,
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.white54,


        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,


          )
        )
      ),

    );
  }
}
